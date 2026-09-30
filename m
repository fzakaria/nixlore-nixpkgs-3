From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/24] music-assistant,nixos/music-assistant: automatically add provider dependencies and check that no incomplete providers are used
Date: Wed, 30 Sep 2026 16:36:48 +0000
Message-ID: <568727.patch.0dc2823cff35@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/0dc2823cff35120434ceec6bbbc85d926478ebf3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930163648.kqYXvvwJjmL-W-tML1IESbC6ENoV2-rOtQTDQi9Up24@z>

---
 .../services/audio/music-assistant.nix        |  14 +-
 pkgs/by-name/mu/music-assistant/package.nix   |  25 ++-
 pkgs/by-name/mu/music-assistant/providers.nix | 175 ++++++++++--------
 .../mu/music-assistant/update-providers.py    |  39 +++-
 4 files changed, 164 insertions(+), 89 deletions(-)

diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
index 4a72a04ff1b9..4f5c4fb6bb4e 100644
--- a/nixos/modules/services/audio/music-assistant.nix
+++ b/nixos/modules/services/audio/music-assistant.nix
@@ -28,6 +28,9 @@ let
   finalPackage = cfg.package.override {
     inherit (cfg) providers;
   };
+  providersWithMissingDependencies = lib.filter (
+    provider: lib.elem provider cfg.package.providersWithMissingDependencies
+  ) cfg.providers;
 in
 
 {
@@ -106,6 +109,15 @@ in
   };
 
   config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = providersWithMissingDependencies == [ ];
+        message = ''
+          The following Music Assistant providers have missing dependencies and cannot be enabled: ${lib.concatStringsSep ", " providersWithMissingDependencies}.
+        '';
+      }
+    ];
+
     networking.firewall = lib.mkIf cfg.openFirewall {
       allowedTCPPorts =
         lib.optional cfg.enable 8097 # Music Assistant stream port
@@ -183,7 +195,7 @@ in
         };
       };
 
-      music-assistant.providers = cfg.package.providersBuiltins;
+      music-assistant.providers = cfg.package.builtinProviders;
     };
 
     systemd.services.music-assistant = {
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 8c569580728e..061b3b8a3d77 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -69,12 +69,19 @@ let
     }
   );
 
-  providersMeta = import ./providers.nix;
-  providerPackages = providersMeta.providers;
+  inherit (import ./providers.nix)
+    builtinProviders
+    providerDependencies
+    providerPackages
+    providersWithMissingDependencies
+    ;
   providerNames = lib.attrNames providerPackages;
-  providerDependencies = lib.concatMap (
+  providersWithDependencies = lib.unique (
+    providers ++ lib.concatMap (provider: providerDependencies.${provider} or [ ]) providers
+  );
+  providerPackageDependencies = lib.concatMap (
     provider: (providerPackages.${provider} pythonPackages)
-  ) providers;
+  ) providersWithDependencies;
 in
 
 assert
@@ -332,13 +339,15 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
   passthru = {
     inherit
-      pythonPackages
-      providerPackages
+      builtinProviders
       providerNames
+      providerDependencies
+      providerPackages
+      providersWithMissingDependencies
+      pythonPackages
       ;
-    providersBuiltins = providersMeta.builtins;
     pythonPath =
-      pythonPackages.makePythonPath providerDependencies
+      pythonPackages.makePythonPath providerPackageDependencies
       + ":${finalAttrs.finalPackage}/${pythonPackages.python.sitePackages}";
     tests = nixosTests.music-assistant;
   };
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index 0d8261146c2f..e6d4c87eebd9 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -2,7 +2,7 @@
 
 {
   version = "2.10.16";
-  builtins = [
+  builtinProviders = [
     "builtin"
     "coverartarchive"
     "fanarttv"
@@ -20,29 +20,38 @@
     "universal_player"
     "wikipedia"
   ];
-  providers = {
-    abc_radio_network = ps: [
+  providerDependencies = {
+    hass_players = [ "hass" ];
+    hue_entertainment = [ "sendspin" ];
+    plex_connect = [ "plex" ];
+    sendspin_source = [ "sendspin" ];
+    sonic_similarity = [ "sonic_analysis" ];
+    subsonic_scrobble = [ "opensubsonic" ];
+    yandex_ynison = [ "yandex_music" ];
+  };
+  providerPackages = {
+    abc_radio_network = _: [
     ];
     acoustid_lookup =
       ps: with ps; [
         pyacoustid
       ];
-    ai_radio = ps: [
+    ai_radio = _: [
     ];
     airplay =
       ps: with ps; [
         pyatv
         srptools
       ];
-    airplay_receiver = ps: [
+    airplay_receiver = _: [
     ];
     alexa =
       ps: with ps; [
         alexapy
       ];
-    ambient_sounds = ps: [
+    ambient_sounds = _: [
     ];
-    amplipi = ps: [
+    amplipi = _: [
     ]; # missing pyamplipi
     apple_music =
       ps: with ps; [
@@ -80,28 +89,28 @@
       ps: with ps; [
         defusedxml
       ];
-    builtin = ps: [
+    builtin = _: [
     ];
     chromecast =
       ps: with ps; [
         pychromecast
       ];
-    coverartarchive = ps: [
+    coverartarchive = _: [
     ];
     deezer =
       ps: with ps; [
         pycryptodome
       ]; # missing deezer-python-gql
-    digitally_incorporated = ps: [
+    digitally_incorporated = _: [
     ];
     dlna =
       ps: with ps; [
         async-upnp-client
         defusedxml
       ];
-    emby = ps: [
+    emby = _: [
     ];
-    fanarttv = ps: [
+    fanarttv = _: [
     ];
     fastmcp_server =
       ps: with ps; [
@@ -111,51 +120,51 @@
       ps: with ps; [
         python-google-drive-api
       ];
-    filesystem_local = ps: [
+    filesystem_local = _: [
     ];
-    filesystem_nfs = ps: [
+    filesystem_nfs = _: [
     ];
     filesystem_onedrive =
       ps: with ps; [
         onedrive-personal-sdk
       ];
-    filesystem_smb = ps: [
+    filesystem_smb = _: [
     ];
     fully_kiosk =
       ps: with ps; [
         python-fullykiosk
       ];
-    genius_lyrics = ps: [
+    genius_lyrics = _: [
     ]; # missing lyricsgenius
-    gpodder = ps: [
+    gpodder = _: [
     ];
     hass =
       ps: with ps; [
         hass-client
       ];
-    hass_players = ps: [
+    hass_players = _: [
     ];
     heos =
       ps: with ps; [
         pyheos
       ];
-    hue_entertainment = ps: [
+    hue_entertainment = _: [
     ]; # missing hue-entertainment
-    ibroadcast = ps: [
+    ibroadcast = _: [
     ]; # missing ibroadcastaio
-    internet_archive = ps: [
+    internet_archive = _: [
     ];
-    itunes_artwork = ps: [
+    itunes_artwork = _: [
     ];
-    itunes_podcasts = ps: [
+    itunes_podcasts = _: [
     ];
     jellyfin =
       ps: with ps; [
         aiojellyfin
       ];
-    kion_music = ps: [
+    kion_music = _: [
     ]; # missing yandex-music
-    lastfm_recommendations = ps: [
+    lastfm_recommendations = _: [
     ];
     lastfm_scrobble =
       ps: with ps; [
@@ -165,15 +174,15 @@
       ps: with ps; [
         liblistenbrainz
       ];
-    local_audio = ps: [
+    local_audio = _: [
     ];
-    loudness_analysis = ps: [
+    loudness_analysis = _: [
     ];
-    lrclib = ps: [
+    lrclib = _: [
     ];
-    mammamiradio = ps: [
+    mammamiradio = _: [
     ];
-    milkdrop_visualizer = ps: [
+    milkdrop_visualizer = _: [
     ];
     mpd =
       ps: with ps; [
@@ -184,45 +193,45 @@
         pydantic
         segno
       ];
-    music_quiz = ps: [
+    music_quiz = _: [
     ];
-    musicbrainz = ps: [
+    musicbrainz = _: [
     ];
     musiccast =
       ps: with ps; [
         aiomusiccast
       ];
-    musicme = ps: [
+    musicme = _: [
     ];
-    neteasecloudmusic = ps: [
+    neteasecloudmusic = _: [
     ];
     nicovideo =
       ps: with ps; [
         pydantic
       ]; # missing niconico.py-ma
-    nts = ps: [
+    nts = _: [
     ];
-    nugs = ps: [
+    nugs = _: [
     ];
-    openai_compatible = ps: [
+    openai_compatible = _: [
     ];
-    openai_tts = ps: [
+    openai_tts = _: [
     ];
     opensubsonic =
       ps: with ps; [
         py-opensonic
       ];
-    orf_radiothek = ps: [
+    orf_radiothek = _: [
     ];
-    overcast = ps: [
+    overcast = _: [
     ];
-    pandora = ps: [
+    pandora = _: [
     ];
-    party = ps: [
+    party = _: [
     ];
-    phishin = ps: [
+    phishin = _: [
     ];
-    playlist_metadata = ps: [
+    playlist_metadata = _: [
     ];
     plex =
       ps: with ps; [
@@ -232,39 +241,39 @@
       ps: with ps; [
         plexapi
       ];
-    pocketcasts = ps: [
+    pocketcasts = _: [
     ];
-    podcast_index = ps: [
+    podcast_index = _: [
     ];
-    podcastfeed = ps: [
+    podcastfeed = _: [
     ];
     profiler =
       ps: with ps; [
         psutil
         yappi
       ];
-    qobuz = ps: [
+    qobuz = _: [
     ];
-    qqmusic = ps: [
+    qqmusic = _: [
     ]; # missing qqmusic-api-python
-    radio_playlist = ps: [
+    radio_playlist = _: [
     ];
     radiobrowser =
       ps: with ps; [
         radios
       ];
-    radioparadise = ps: [
+    radioparadise = _: [
     ];
-    rain_mood = ps: [
+    rain_mood = _: [
     ];
-    recommendations = ps: [
+    recommendations = _: [
     ];
     roku_media_assistant =
       ps: with ps; [
         async-upnp-client
         rokuecp
       ];
-    samsung_wam = ps: [
+    samsung_wam = _: [
     ]; # missing pywam
     sendspin =
       ps:
@@ -278,7 +287,7 @@
       ps: with ps; [
         soxr
       ];
-    siriusxm = ps: [
+    siriusxm = _: [
     ]; # missing sxm
     smart_fades =
       ps: with ps; [
@@ -286,7 +295,7 @@
         kaldi-native-fbank
         nnaudio
       ];
-    smart_playlist = ps: [
+    smart_playlist = _: [
     ];
     snapcast =
       ps: with ps; [
@@ -294,7 +303,7 @@
         snapcast
         websocket-client
       ];
-    somafm = ps: [
+    somafm = _: [
     ];
     sonic_analysis =
       ps: with ps; [
@@ -327,7 +336,7 @@
       ps: with ps; [
         pkce
       ];
-    spotify_connect = ps: [
+    spotify_connect = _: [
     ];
     squeezelite =
       ps: with ps; [
@@ -337,44 +346,44 @@
       ps: with ps; [
         pycryptodome
       ];
-    subsonic_scrobble = ps: [
+    subsonic_scrobble = _: [
     ];
-    sverigesradio = ps: [
+    sverigesradio = _: [
     ];
-    sync_group = ps: [
+    sync_group = _: [
     ];
-    teddycloud = ps: [
+    teddycloud = _: [
     ];
-    test = ps: [
+    test = _: [
     ];
-    theaudiodb = ps: [
+    theaudiodb = _: [
     ];
-    tidal = ps: [
+    tidal = _: [
     ];
-    tunein = ps: [
+    tunein = _: [
     ];
-    universal_group = ps: [
+    universal_group = _: [
     ];
-    universal_player = ps: [
+    universal_player = _: [
     ];
     vban_receiver =
       ps: with ps; [
         aiovban
       ];
-    webdav = ps: [
+    webdav = _: [
     ];
     wiim =
       ps: with ps; [
         pywiim
         wiim
       ];
-    wikipedia = ps: [
+    wikipedia = _: [
     ];
     yandex_music =
       ps: with ps; [
         segno
       ]; # missing yandex-music, ya-passport-auth
-    yandex_smarthome = ps: [
+    yandex_smarthome = _: [
     ]; # missing ya-passport-auth, ya-dialogs-api
     yandex_station =
       ps: with ps; [
@@ -384,7 +393,7 @@
       ps: with ps; [
         segno
       ]; # missing ya-passport-auth
-    yousee = ps: [
+    yousee = _: [
     ];
     ytmusic =
       ps: with ps; [
@@ -392,9 +401,27 @@
         duration-parser
         yt-dlp
         ytmusicapi
-      ]; # missing deno
-    zvuk_music = ps: [
+      ];
+    zvuk_music = _: [
     ];
     # missing zvuk-music
   };
+  providersWithMissingDependencies = [
+    "amplipi"
+    "bbc_sounds"
+    "deezer"
+    "genius_lyrics"
+    "hue_entertainment"
+    "ibroadcast"
+    "kion_music"
+    "nicovideo"
+    "qqmusic"
+    "samsung_wam"
+    "siriusxm"
+    "yandex_music"
+    "yandex_smarthome"
+    "yandex_station"
+    "yandex_ynison"
+    "zvuk_music"
+  ];
 }
diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
index 193cf31de7c1..caf9eb75c5eb 100755
--- a/pkgs/by-name/mu/music-assistant/update-providers.py
+++ b/pkgs/by-name/mu/music-assistant/update-providers.py
@@ -24,14 +24,19 @@ TEMPLATE = """# Do not edit manually, run ./update-providers.py
 
 {
   version = "{{ version }}";
-  builtins = [
+  builtinProviders = [
 {%- for builtin in builtins | sort %}
     "{{ builtin }}"
 {%- endfor %}
   ];
-  providers = {
+  providerDependencies = {
+{%- for provider in providers | sort(attribute='domain') if provider.depends_on %}
+    {{ provider.domain }} = [ "{{ provider.depends_on | sort | join('\", \"') }}" ];
+{%- endfor %}
+  };
+  providerPackages = {
 {%- for provider in providers | sort(attribute='domain') %}
-    {{ provider.domain }} = {% if provider.available %}ps: with ps;{% else %}ps:{% endif %} [
+    {{ provider.domain }} = {% if provider.available or provider.extra_list_deps %}ps: with ps;{% else %}_:{% endif %} [
 {%- for requirement in provider.available | sort %}
     {{ requirement }}
 {%- endfor %}
@@ -42,6 +47,11 @@ TEMPLATE = """# Do not edit manually, run ./update-providers.py
 ;{% if provider.missing %} # missing {{ ", ".join(provider.missing) }}{% endif %}
 {%- endfor %}
   };
+  providersWithMissingDependencies = [
+{%- for domain in providersWithMissingDependencies %}
+    "{{ domain }}"
+{%- endfor %}
+  ];
 }
 
 """
@@ -81,6 +91,11 @@ EXTRA_LIST_DEPS = {
     "sendspin": ["aiosendspin.optional-dependencies.server"],
 }
 
+EXTERNAL_REQUIREMENTS = {
+    # Added to PATH by the module
+    "ytmusic": ["deno"],
+}
+
 
 def run_sync(cmd: list[str]) -> None:
     print(f"$ {' '.join(cmd)}")
@@ -207,6 +222,7 @@ class Provider:
     available: list[str] = field(default_factory=list)
     missing: list[str] = field(default_factory=list)
     extra_list_deps: list[str] = field(default_factory=list)
+    depends_on: list[str] = field(default_factory=list)
 
     def __eq__(self, other):
         return self.domain == other.domain
@@ -219,7 +235,10 @@ async def resolve_providers(manifests) -> tuple[set, set]:
     errors = []
     providers = set()
     for manifest in manifests:
-        provider = Provider(manifest.domain)
+        provider = Provider(
+            domain=manifest.domain,
+            depends_on=[manifest.depends_on] if manifest.depends_on else [],
+        )
         requirements = manifest.requirements
         for requirement in requirements:
             # allow substituting requirement specifications that packaging cannot parse
@@ -227,6 +246,8 @@ async def resolve_providers(manifests) -> tuple[set, set]:
                 requirement = PACKAGE_MAP[requirement]
 
             requirement = Requirement(requirement)
+            if requirement.name in EXTERNAL_REQUIREMENTS.get(manifest.domain, []):
+                continue
             try:
                 attr = resolve_package_attribute(requirement.name)
                 provider.available.append(attr)
@@ -260,9 +281,15 @@ async def resolve_providers(manifests) -> tuple[set, set]:
 def render(outpath: str, version: str, providers: set, builtins: set):
     env = Environment()
     template = env.from_string(TEMPLATE)
-    template.stream(version=version, providers=providers, builtins=builtins).dump(
-        outpath
+    providers_with_missing_dependencies = sorted(
+        provider.domain for provider in providers if provider.missing
     )
+    template.stream(
+        version=version,
+        providers=providers,
+        builtins=builtins,
+        providersWithMissingDependencies=providers_with_missing_dependencies,
+    ).dump(outpath)
 
 
 async def main():
