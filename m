From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: enable dbus features, fix playback issues
Date: Fri, 17 Jan 2020 07:39:10 +0000
Message-ID: <77853.rc367802205@nixpkgs.nixlore.dev>
In-Reply-To: <77853.patch.e42c4f61935b@nixpkgs.nixlore.dev>
References: <77853@nixpkgs.nixlore.dev> <77853.patch.e42c4f61935b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77853#discussion_r367802205
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
> @@ -23,17 +23,14 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> -    systemd.services.spotifyd = {
> +    systemd.user.services.spotifyd = {

I still think using the service file from the package would be better:

```patch
diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
index 61058a2f419..102259f8b0d 100644
--- a/nixos/modules/services/audio/spotifyd.nix
+++ b/nixos/modules/services/audio/spotifyd.nix
@@ -24,15 +24,14 @@ in
 
   config = mkIf cfg.enable {
     systemd.user.services.spotifyd = {
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network-online.target" "sound.target" ];
-      description = "spotifyd, a Spotify playing daemon";
       serviceConfig = {
+        # Overriding config file location
+        # Keep in sync with ${spotifyd}/lib/systemd/user/spotifyd.service
         ExecStart = "${pkgs.spotifyd}/bin/spotifyd --no-daemon --config-path ${spotifydConf}";
-        Restart = "always";
-        RestartSec = 12;
       };
     };
+
+    systemd.packages = [ pkgs.spotifyd ];
   };
 
   meta.maintainers = [ maintainers.anderslundstedt ];
diff --git a/pkgs/applications/audio/spotifyd/default.nix b/pkgs/applications/audio/spotifyd/default.nix
index ad84d5298d4..266a27ccf13 100644
--- a/pkgs/applications/audio/spotifyd/default.nix
+++ b/pkgs/applications/audio/spotifyd/default.nix
@@ -39,6 +39,14 @@ in rustPlatform.buildRustPackage rec {
 
   doCheck = false;
 
+  postPatch = ''
+    substituteInPlace contrib/spotifyd.service --replace "/usr/bin" "$out/bin"
+  '';
+
+  postInstall = ''
+    install -Dm644 contrib/spotifyd.service $out/lib/systemd/user/spotifyd.service
+  '';
+
   meta = with stdenv.lib; {
     description = "An open source Spotify client running as a UNIX daemon";
     homepage = "https://github.com/Spotifyd/spotifyd";
```
