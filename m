From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] music-assistant: 2.10.16 -> 2.11.1
Date: Wed, 23 Dec 2026 16:08:24 +0000
Message-ID: <606534.patch.582f8b4dd5fe@nixpkgs.nixlore.dev>
In-Reply-To: <606534@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534/commits/582f8b4dd5fe7bd3cb18d729ffd0ea1ff82be71f
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GitHub Copilot: gpt-6.2-astra
---
 .../mu/music-assistant/aiolibdatachannel.nix  |  80 -----
 .../mu/music-assistant/cliairplay.patch       |  28 +-
 .../community-dependency-paths.patch          |  16 +
 .../music-assistant/dont-install-deps.patch   | 119 ++++---
 pkgs/by-name/mu/music-assistant/ffmpeg.patch  | 310 ------------------
 pkgs/by-name/mu/music-assistant/frontend.nix  |  11 +-
 pkgs/by-name/mu/music-assistant/package.nix   | 192 ++++++-----
 .../mu/music-assistant/test-fixtures.patch    | 209 ++++++++++++
 8 files changed, 429 insertions(+), 536 deletions(-)
 delete mode 100644 pkgs/by-name/mu/music-assistant/aiolibdatachannel.nix
 create mode 100644 pkgs/by-name/mu/music-assistant/community-dependency-paths.patch
 delete mode 100644 pkgs/by-name/mu/music-assistant/ffmpeg.patch
 create mode 100644 pkgs/by-name/mu/music-assistant/test-fixtures.patch

diff --git a/pkgs/by-name/mu/music-assistant/aiolibdatachannel.nix b/pkgs/by-name/mu/music-assistant/aiolibdatachannel.nix
deleted file mode 100644
index 6557c4f3a091..000000000000
--- a/pkgs/by-name/mu/music-assistant/aiolibdatachannel.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  cmake,
-  fetchFromGitHub,
-  music-assistant,
-  nanobind,
-  ninja,
-  openssl,
-  pytest-asyncio,
-  pytestCheckHook,
-  scikit-build-core,
-  setuptools-scm,
-}:
-
-buildPythonPackage {
-  pname = "aiolibdatachannel";
-  version = "2026.5.22-unstable-2026-07-23";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "music-assistant";
-    repo = "aiolibdatachannel";
-    # feat/certpem-testdrive branch
-    rev = "950e7f0fef33000e701bae48e4872913cebbcc9a";
-    fetchSubmodules = true;
-    hash = "sha256-y9tnlAQK+BAfXxy7sdNpxA5jOukMw+XkYEwPBj0JZC4=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'setuptools-scm>=8,<9' 'setuptools-scm>=8' \
-      --replace-fail 'dynamic = ["version"]' 'version = "2026.5.22"'
-  '';
-
-  env.AIOLIB_REQUIRE_NATIVE = "1";
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
-
-  dontUseCmakeConfigure = true;
-
-  build-system = [
-    nanobind
-    scikit-build-core
-    setuptools-scm
-  ];
-
-  buildInputs = [
-    openssl
-  ];
-
-  preCheck = ''
-    rm -r aiolibdatachannel
-  '';
-
-  nativeCheckInputs = [
-    openssl
-    pytest-asyncio
-    pytestCheckHook
-  ];
-
-  disabledTestPaths = [
-    # require local networking
-    "tests/test_async_iterators.py::test_ice_candidates_terminates_on_gathering_complete"
-    "tests/test_events.py::test_events_emits_expected_types_during_gathering"
-    "tests/test_loopback.py::test_loopback_datachannel"
-  ];
-
-  pythonImportsCheck = [ "aiolibdatachannel" ];
-
-  meta = {
-    description = "asyncio-friendly Python wrapper for libdatachannel (WebRTC Data Channels)";
-    homepage = "https://github.com/music-assistant/aiolibdatachannel/tree/feat/certpem-testdrive";
-    license = lib.licenses.mpl20;
-    inherit (music-assistant.meta) maintainers;
-  };
-}
diff --git a/pkgs/by-name/mu/music-assistant/cliairplay.patch b/pkgs/by-name/mu/music-assistant/cliairplay.patch
index ba3b0c7e01d0..172b13d9ad80 100644
--- a/pkgs/by-name/mu/music-assistant/cliairplay.patch
+++ b/pkgs/by-name/mu/music-assistant/cliairplay.patch
@@ -1,17 +1,17 @@
 diff --git a/music_assistant/providers/airplay/helpers.py b/music_assistant/providers/airplay/helpers.py
-index e7f38aae7..ec81fe539 100644
+index 2c4f79fac..48955154e 100644
 --- a/music_assistant/providers/airplay/helpers.py
 +++ b/music_assistant/providers/airplay/helpers.py
-@@ -9,6 +9,7 @@
- import re
- import time
+@@ -10,6 +10,7 @@ import re
+ from dataclasses import dataclass
+ from enum import StrEnum
  from fnmatch import fnmatchcase
 +from shutil import which
- from typing import TYPE_CHECKING, Any, Final
- 
+ from typing import TYPE_CHECKING, Any
+
  from aiohttp import ClientError, ClientTimeout
-@@ -291,14 +292,7 @@ async def get_cli_binary() -> str:
- 
+@@ -465,14 +466,7 @@ async def get_cli_binary() -> str:
+
      :raises RuntimeError: If the binary cannot be found.
      """
 -    system = platform.system()
@@ -23,23 +23,23 @@ index e7f38aae7..ec81fe539 100644
 -    base_path = os.path.join(os.path.dirname(__file__), "bin")
 -    binary_path = os.path.join(base_path, binary_name)
 +    binary_path = which("cliairplay")
- 
+
      try:
          returncode, output = await check_output(
-@@ -309,14 +303,14 @@ async def get_cli_binary() -> str:
+@@ -483,14 +477,14 @@ async def get_cli_binary() -> str:
              return binary_path
      except TimeoutError:
          msg = (
 -            f"{binary_name} did not respond to --check within "
-+            f"cliairplay did not respond to --check within "
++            "cliairplay did not respond to --check within "
              f"{_CLI_BINARY_CHECK_TIMEOUT:.0f}s (first-run verification or a wedged binary)"
          )
          raise RuntimeError(msg) from None
      except OSError:
          pass
- 
+
 -    msg = f"Unable to locate {binary_name} for {system.lower()}/{architecture.lower()}"
 +    msg = "Unable to locate cliairplay"
      raise RuntimeError(msg)
- 
- 
+
+
diff --git a/pkgs/by-name/mu/music-assistant/community-dependency-paths.patch b/pkgs/by-name/mu/music-assistant/community-dependency-paths.patch
new file mode 100644
index 000000000000..08d54f8f0f8f
--- /dev/null
+++ b/pkgs/by-name/mu/music-assistant/community-dependency-paths.patch
@@ -0,0 +1,16 @@
+diff --git a/music_assistant/controllers/community_catalog/dependencies.py b/music_assistant/controllers/community_catalog/dependencies.py
+--- a/music_assistant/controllers/community_catalog/dependencies.py
++++ b/music_assistant/controllers/community_catalog/dependencies.py
+@@ -292,10 +292,12 @@ class CommunityDependencies:
+ def _server_constraints() -> list[str]:
+     """Return the distributions of the server's own environment as sorted pins (blocking)."""
+     paths = sysconfig.get_paths()
++    # Nix adds the server's dependencies to sys.path from separate store outputs.
++    store_paths = {path for path in sys.path if path.startswith("/nix/store/")}
+     versions = {
+         _canonical_name(dist.name): dist.version
+-        for dist in distributions(path=list({paths["purelib"], paths["platlib"]}))
++        for dist in distributions(path=list({paths["purelib"], paths["platlib"]} | store_paths))
+     }
+     return sorted(f"{name}=={version}" for name, version in versions.items())
+ 
diff --git a/pkgs/by-name/mu/music-assistant/dont-install-deps.patch b/pkgs/by-name/mu/music-assistant/dont-install-deps.patch
index 31d716379c2f..11085b9c0f6f 100644
--- a/pkgs/by-name/mu/music-assistant/dont-install-deps.patch
+++ b/pkgs/by-name/mu/music-assistant/dont-install-deps.patch
@@ -1,11 +1,21 @@
 diff --git a/music_assistant/helpers/util.py b/music_assistant/helpers/util.py
-index 2eea3bcff..055f8f2e8 100644
 --- a/music_assistant/helpers/util.py
 +++ b/music_assistant/helpers/util.py
-@@ -1413,35 +1413,11 @@ async def _get_provider_module() -> ProviderModuleType:
-         module = await import_module_in_thread(f".{domain}", "music_assistant.providers")
-         return cast("ProviderModuleType", module)
- 
+@@ -1543,9 +1543,6 @@
+ # pool while waiting; only the import itself is serialized, providers still load concurrently.
+ _IMPORT_EXECUTOR = ThreadPoolExecutor(max_workers=1, thread_name_prefix="module_import")
+
+-# requirements verified this session, so repeated (config) loads skip the version check
+-_checked_requirements: set[str] = set()
+-
+
+ async def import_module_in_thread(name: str, package: str | None = None) -> ModuleType:
+     """
+@@ -1584,36 +1581,14 @@ async def load_provider_module(manifest: ProviderManifest) -> ProviderModuleType
+         # nothing a community provider asks for may end up in the server environment
+         return await _get_provider_module()
+
+-    requirements = manifest.requirements
 -    # ensure module requirements are met
 -    for requirement in requirements:
 -        if requirement in _checked_requirements:
@@ -28,33 +38,56 @@ index 2eea3bcff..055f8f2e8 100644
      # try to load the module
      try:
          return await _get_provider_module()
-     except ImportError:
+-    except ImportError:
 -        # (re)install ALL requirements
 -        for requirement in requirements:
 -            await install_package(requirement)
 -    # try loading the provider again to be safe
 -    # this will fail if something else is wrong (as it should)
 -    return await _get_provider_module()
-+        raise RuntimeError(f"Configure {domain} in `services.music-assistant.providers` to install the required dependencies.")
- 
- 
- async def has_tmpfs_mount() -> bool:
++    except ImportError as err:
++        raise RuntimeError(
++            f"Configure {manifest.domain} in `services.music-assistant.providers` "
++            "to install the required dependencies."
++        ) from err
+
+
+ def set_provider_tier(manifest: ProviderManifest, tier: ProviderTier) -> None:
 diff --git a/music_assistant/providers/ytmusic/__init__.py b/music_assistant/providers/ytmusic/__init__.py
-index 81d209910..40516d7be 100644
 --- a/music_assistant/providers/ytmusic/__init__.py
 +++ b/music_assistant/providers/ytmusic/__init__.py
-@@ -59,10 +59,7 @@
- )
+@@ -7,7 +7,6 @@
+ import importlib
+ import logging
+ import secrets
+-import sys
+ import time
+ from collections import Counter
+ from collections.abc import AsyncGenerator, Iterable, Sequence
+@@ -76,13 +75,7 @@
  from music_assistant.controllers.cache import use_cache
- from music_assistant.helpers.util import (
+ from music_assistant.controllers.music.constants import CACHE_CATEGORY_SEARCH_RESULTS
+ from music_assistant.helpers.playlists import validate_playlist_block_move
+-from music_assistant.helpers.util import (
 -    get_package_version,
 -    import_module_in_thread,
-     infer_album_type,
+-    infer_album_type,
 -    install_package,
-     parse_title_and_version,
- )
+-    parse_title_and_version,
+-)
++from music_assistant.helpers.util import infer_album_type, parse_title_and_version
  from music_assistant.models.music_provider import MusicProvider
-@@ -181,7 +179,6 @@ async def get_config_entries(self) -> tuple[ConfigEntry, ...]:
+ from music_assistant.models.recommendation_payload import RecommendationPayloadMixin
+ from music_assistant.models.troubleshoot import TroubleshootProblem
+@@ -171,7 +164,6 @@
+ )
+ DYNAMIC_PLAYLIST_TRACK_LIMIT = 300
+ YTM_PREMIUM_CHECK_TRACK_ID = "dQw4w9WgXcQ"
+-PACKAGES_TO_INSTALL = ("yt-dlp[default]", "bgutil-ytdlp-pot-provider")
+ DEFAULT_STREAM_URL_EXPIRATION = 3600  # 1 hour
+
+ SUPPORTED_FEATURES = {
+@@ -289,7 +281,6 @@
      async def handle_async_init(self) -> None:
          """Set up the YTMusic provider."""
          logging.getLogger("yt_dlp").setLevel(self.logger.level + 10)
@@ -62,7 +95,10 @@ index 81d209910..40516d7be 100644
          self._cookie = str(self.get_setup_value(CONF_COOKIE))
          self._po_token_server_url = (
              self.get_setup_value(CONF_PO_TOKEN_SERVER_URL) or DEFAULT_PO_TOKEN_SERVER_URL
-@@ -1318,22 +1318,0 @@
+@@ -1786,42 +1777,6 @@
+             )
+         return result
+
 -    async def _install_packages(self) -> None:
 -        """Install frequently changing packages dynamically."""
 -        # NOTE: Google breaks things quite often which requires us to update
@@ -85,22 +121,29 @@ index 81d209910..40516d7be 100644
 -            raise SetupFailedError("Package yt_dlp failed to install")
 -        await self._warn_if_ytdlp_outdated_in_process()
 -
-diff --git a/tests/providers/ytmusic/test_ytmusic.py b/tests/providers/ytmusic/test_ytmusic.py
---- a/tests/providers/ytmusic/test_ytmusic.py
-+++ b/tests/providers/ytmusic/test_ytmusic.py
-@@ -91,7 +91,6 @@
-         return_value=_ping_context_manager(exc=ClientError("connection refused"))
-     )
-     with (
--        patch.object(provider, "_install_packages", AsyncMock()),
-         patch.object(provider, "get_setup_value", return_value=""),
-         pytest.raises(SetupFailedError) as exc_info,
-     ):
-@@ -148,7 +147,6 @@
-         CONF_PO_TOKEN_SERVER_URL: "",
-     }
-     with (
--        patch.object(provider, "_install_packages", AsyncMock()),
-         patch.object(provider, "_verify_po_token_url", AsyncMock(return_value=True)),
-         patch.object(provider, "get_setup_value", side_effect=setup_values.get),
-         pytest.raises(LoginFailed) as exc_info,
+-    async def _warn_if_ytdlp_outdated_in_process(self) -> None:
+-        """Warn when the yt_dlp loaded in this process is older than the installed package."""
+-        loaded = sys.modules.get("yt_dlp.version")
+-        installed = await get_package_version("yt-dlp")
+-        if loaded is None or installed is None:
+-            return
+-        # yt_dlp reports zero padded dates (2026.06.09), package metadata doesn't (2026.6.9)
+-        if _version_parts(loaded.__version__) != _version_parts(installed):
+-            self.logger.warning(
+-                "yt-dlp was updated from %s to %s, restart the server to use the new version",
+-                loaded.__version__,
+-                installed,
+-            )
+-
+     @use_cache(3600)  # Cache for 1 hour
+     async def _get_artist_obj(self, prov_artist_id: str, language: str) -> dict[str, Any]:
+         """
+@@ -1921,8 +1876,3 @@
+ async def _no_results() -> list[dict[str, Any]]:
+     """Stand in for a search that is not needed."""
+     return []
+-
+-
+-def _version_parts(version: str) -> list[int]:
+-    """Return the numeric parts of a yt-dlp version."""
+-    return [int(part) for part in version.split(".")]
diff --git a/pkgs/by-name/mu/music-assistant/ffmpeg.patch b/pkgs/by-name/mu/music-assistant/ffmpeg.patch
deleted file mode 100644
index 80691bcd1967..000000000000
--- a/pkgs/by-name/mu/music-assistant/ffmpeg.patch
+++ /dev/null
@@ -1,310 +0,0 @@
-diff --git a/music_assistant/controllers/config/dsp.py b/music_assistant/controllers/config/dsp.py
-index a33c8eb73..5dca8813b 100644
---- a/music_assistant/controllers/config/dsp.py
-+++ b/music_assistant/controllers/config/dsp.py
-@@ -187,7 +187,7 @@ async def upload_dsp_ir(self, name: str, data: str) -> dict[str, Any]:
-             # transcoding to wav both validates the upload is decodable audio and
-             # gives afir a format it can always read back at playback time
-             returncode, output = await check_output(
--                "ffmpeg",
-+                "@ffmpeg@",
-                 "-hide_banner",
-                 "-loglevel",
-                 "error",
-diff --git a/music_assistant/controllers/streams/smart_fades/fades.py b/music_assistant/controllers/streams/smart_fades/fades.py
-index 9a35a55dd..05f29df7a 100644
---- a/music_assistant/controllers/streams/smart_fades/fades.py
-+++ b/music_assistant/controllers/streams/smart_fades/fades.py
-@@ -242,7 +242,7 @@ def _mix_ffmpeg_args(self, pcm_format: AudioFormat, fadeout_read_fd: int) -> lis
-             pcm_format.content_type.value,
-         ]
-         return [
--            "ffmpeg",
-+            "@ffmpeg@",
-             "-hide_banner",
-             "-loglevel",
-             "error",
-diff --git a/music_assistant/helpers/audio.py b/music_assistant/helpers/audio.py
-index ce3b5e580..702722cc4 100644
---- a/music_assistant/helpers/audio.py
-+++ b/music_assistant/helpers/audio.py
-@@ -157,7 +157,7 @@ async def strip_silence(
-     :param pcm_format: AudioFormat of the audio data.
-     :param reverse: If True, strip from end instead of beginning.
-     """
--    args = ["ffmpeg", "-hide_banner", "-loglevel", "quiet"]
-+    args = ["@ffmpeg@", "-hide_banner", "-loglevel", "quiet"]
-     args += [
-         "-acodec",
-         pcm_format.content_type.name.lower(),
-@@ -511,7 +511,7 @@ async def get_silence(
-         return
-     # use ffmpeg for all other encodings
-     args = [
--        "ffmpeg",
-+        "@ffmpeg@",
-         "-hide_banner",
-         "-loglevel",
-         "quiet",
-diff --git a/music_assistant/helpers/ffmpeg.py b/music_assistant/helpers/ffmpeg.py
-index 71fffbb99..371549269 100644
---- a/music_assistant/helpers/ffmpeg.py
-+++ b/music_assistant/helpers/ffmpeg.py
-@@ -518,7 +518,7 @@ def get_ffmpeg_args(
-         extra_output_args = []
-     # the binary plus the options that apply to the command as a whole
-     global_args = [
--        "ffmpeg",
-+        "@ffmpeg@",
-         "-hide_banner",
-         "-loglevel",
-         loglevel,
-@@ -689,7 +689,7 @@ async def check_ffmpeg_version() -> None:
-     """Check that ffmpeg is present and usable, and cache the capabilities it reports."""
-     # check for FFmpeg presence
-     try:
--        returncode, output = await check_output("ffmpeg", "-version")
-+        returncode, output = await check_output("@ffmpeg@", "-version")
-     except FileNotFoundError:
-         raise AudioError(
-             "FFmpeg binary is missing from system. "
-@@ -717,7 +717,7 @@ async def check_ffmpeg_version() -> None:
-     # which builds from git report as e.g. "N-121037-g1234567". A probe that fails reads as
-     # "not blocked", so the check stays in place. Drop this once every supported build
-     # whitelists CMAF.
--    returncode, hls_options = await check_output("ffmpeg", "-hide_banner", "-h", "demuxer=hls")
-+    returncode, hls_options = await check_output("@ffmpeg@", "-hide_banner", "-h", "demuxer=hls")
-     cmaf_blocked = (
-         returncode == 0 and b"extension_picky" in hls_options and b"cmfa" not in hls_options
-     )
-diff --git a/music_assistant/helpers/tags.py b/music_assistant/helpers/tags.py
-index 87e37be5e..d1a17e742 100644
---- a/music_assistant/helpers/tags.py
-+++ b/music_assistant/helpers/tags.py
-@@ -702,8 +702,8 @@ async def async_parse_tags(
-     :param file_size: Size of the file, to estimate a missing duration from its bitrate.
-     :param require_duration: Decode the whole file when its duration is not in its header.
-     """
-     args = [
--        "ffprobe",
-+        "@ffprobe@",
-         "-hide_banner",
-         "-loglevel",
-         "error",
-@@ -736,8 +736,8 @@ async def async_parse_tags(
-         tags = await asyncio.to_thread(_parse_tags_output, res, input_file, file_size)
-         del res
-         if not tags.duration and require_duration:
-             duration_args = [
--                "ffmpeg",
-+                "@ffmpeg@",
-                 "-hide_banner",
-                 "-loglevel",
-                 "info",
-@@ -1473,7 +1473,7 @@ async def get_embedded_image(input_file: str) -> bytes | None:
- 
-     # Use FFmpeg for all other cases (URLs, ID3 tags, Vorbis comments, etc.)
-     args = [
--        "ffmpeg",
-+        "@ffmpeg@",
-         "-hide_banner",
-         "-loglevel",
-         "error",
-diff --git a/music_assistant/providers/ai_radio/rendering.py b/music_assistant/providers/ai_radio/rendering.py
-index 9f632931b..2b95433ad 100644
---- a/music_assistant/providers/ai_radio/rendering.py
-+++ b/music_assistant/providers/ai_radio/rendering.py
-@@ -408,7 +408,7 @@ async def _measure_loudness(self, path: str) -> float | None:
-         """Return the integrated loudness of the given audio in LUFS, or None when it fails."""
-         try:
-             returncode, output = await check_output(
--                "ffmpeg",
-+                "@ffmpeg@",
-                 "-hide_banner",
-                 "-nostats",
-                 "-i",
-diff --git a/music_assistant/providers/ambient_sounds/__init__.py b/music_assistant/providers/ambient_sounds/__init__.py
-index 2332005d4..84d13d84f 100644
---- a/music_assistant/providers/ambient_sounds/__init__.py
-+++ b/music_assistant/providers/ambient_sounds/__init__.py
-@@ -330,7 +330,7 @@ async def _ensure_rendered(self, preset_id: str, preset: AmbientPreset) -> str:
-             # leave a partial file behind at the final path
-             tmp_path = f"{file_path}.tmp"
-             returncode, output = await check_output(
--                "ffmpeg",
-+                "@ffmpeg@",
-                 "-hide_banner",
-                 "-loglevel",
-                 "error",
-diff --git a/scripts/perf/run_benchmark.py b/scripts/perf/run_benchmark.py
-index beb242c0a..b98329e31 100644
---- a/scripts/perf/run_benchmark.py
-+++ b/scripts/perf/run_benchmark.py
-@@ -883,7 +883,7 @@ def _git(*args: str) -> str:
-                     cpu = line.split(":", 1)[1].strip()
-                     break
-     ffmpeg = subprocess.run(
--        ["ffmpeg", "-version"],  # noqa: S607
-+        ["@ffmpeg@", "-version"],  # noqa: S607
-         capture_output=True,
-         text=True,
-         check=False,
-diff --git a/tests/controllers/config/test_dsp.py b/tests/controllers/config/test_dsp.py
-index d5bf3f38b..a9413c2cc 100644
---- a/tests/controllers/config/test_dsp.py
-+++ b/tests/controllers/config/test_dsp.py
-@@ -176,7 +176,7 @@ def _wav_bytes(tmp_path: Path, channels: int = 2, duration: float = 0.1) -> byte
-     wav_path = tmp_path / f"source_{channels}ch_{duration}s.wav"
-     subprocess.run(  # noqa: S603
-         [  # noqa: S607
--            "ffmpeg",
-+            "@ffmpeg@",
-             "-y",
-             "-f",
-             "lavfi",
-@@ -197,7 +197,7 @@ def _silent_flac_bytes(tmp_path: Path, duration: float) -> bytes:
-     flac_path = tmp_path / f"silence_{duration}s.flac"
-     subprocess.run(  # noqa: S603
-         [  # noqa: S607
--            "ffmpeg",
-+            "@ffmpeg@",
-             "-y",
-             "-f",
-             "lavfi",
-diff --git a/tests/helpers/test_ffmpeg.py b/tests/helpers/test_ffmpeg.py
-index fdf723028..a2f1b9aa8 100644
---- a/tests/helpers/test_ffmpeg.py
-+++ b/tests/helpers/test_ffmpeg.py
-@@ -127,7 +127,7 @@ def test_multichannel_pcm_folds_down_without_stretching(tmp_path: Path) -> None:
-     # only the rear channels carry a tone: a downmix that drops them yields silence
-     subprocess.run(  # noqa: S603
-         [  # noqa: S607
--            "ffmpeg",
-+            "@ffmpeg@",
-             "-y",
-             "-f",
-             "lavfi",
-@@ -163,7 +163,7 @@ def test_multichannel_pcm_folds_down_without_stretching(tmp_path: Path) -> None:
- 
-     duration = subprocess.run(  # noqa: S603
-         [  # noqa: S607
--            "ffprobe",
-+            "@ffprobe@",
-             "-v",
-             "error",
-             "-show_entries",
-@@ -451,7 +451,7 @@ def overlay_file(tmp_path: Path) -> Path:
-     """Generate a 1 second mono sine-tone wav file to use as overlay source."""
-     overlay_path = tmp_path / "overlay.wav"
-     subprocess.run(  # noqa: S603
--        ["ffmpeg", "-f", "lavfi", "-i", "sine=frequency=440:duration=1", str(overlay_path)],  # noqa: S607
-+        ["@ffmpeg@", "-f", "lavfi", "-i", "sine=frequency=440:duration=1", str(overlay_path)],  # noqa: S607
-         check=True,
-         capture_output=True,
-     )
-@@ -464,7 +464,7 @@ def overlay_file_stereo(tmp_path: Path) -> Path:
-     overlay_path = tmp_path / "overlay_stereo.wav"
-     subprocess.run(  # noqa: S603
-         [  # noqa: S607
--            "ffmpeg",
-+            "@ffmpeg@",
-             "-f",
-             "lavfi",
-             "-i",
-@@ -485,7 +485,7 @@ def overlay_file_wide_stereo(tmp_path: Path) -> Path:
-     overlay_path = tmp_path / "overlay_wide.wav"
-     subprocess.run(  # noqa: S603
-         [  # noqa: S607
--            "ffmpeg",
-+            "@ffmpeg@",
-             "-f",
-             "lavfi",
-             "-i",
-@@ -506,7 +506,7 @@ def overlay_file_with_silent_intro(tmp_path: Path) -> Path:
-     overlay_path = tmp_path / "overlay_silent_intro.wav"
-     subprocess.run(  # noqa: S603
-         [  # noqa: S607
--            "ffmpeg",
-+            "@ffmpeg@",
-             "-f",
-             "lavfi",
-             "-i",
-@@ -1067,7 +1067,7 @@ def _rms_db(path: Path) -> float:
-     """Return the overall RMS level of an audio file in dB via ffmpeg astats."""
-     output = subprocess.run(  # noqa: S603
-         [  # noqa: S607
--            "ffmpeg",
-+            "@ffmpeg@",
-             "-hide_banner",
-             "-nostats",
-             "-i",
-@@ -1095,7 +1095,7 @@ def test_filtergraph_complex_runs_in_ffmpeg(tmp_path: Path) -> None:
-     out = tmp_path / "out.wav"
-     subprocess.run(  # noqa: S603
-         [  # noqa: S607
--            "ffmpeg",
-+            "@ffmpeg@",
-             "-y",
-             "-f",
-             "lavfi",
-@@ -1111,7 +1111,7 @@ def test_filtergraph_complex_runs_in_ffmpeg(tmp_path: Path) -> None:
-     # a single-sample impulse is the identity IR: convolving with it returns the input
-     subprocess.run(  # noqa: S603
-         [  # noqa: S607
--            "ffmpeg",
-+            "@ffmpeg@",
-             "-y",
-             "-f",
-             "lavfi",
-@@ -1127,7 +1127,7 @@ def test_filtergraph_complex_runs_in_ffmpeg(tmp_path: Path) -> None:
-     )
-     result = subprocess.run(  # noqa: S603
-         [  # noqa: S607
--            "ffmpeg",
-+            "@ffmpeg@",
-             "-hide_banner",
-             "-loglevel",
-             "error",
-@@ -1154,7 +1154,7 @@ def test_mono_source_keeps_its_level_when_widened_to_stereo(tmp_path: Path) -> N
-     out = tmp_path / "stereo.wav"
-     subprocess.run(  # noqa: S603
-         [  # noqa: S607
--            "ffmpeg",
-+            "@ffmpeg@",
-             "-y",
-             "-f",
-             "lavfi",
-diff --git a/tests/helpers/test_images.py b/tests/helpers/test_images.py
-index dfc436bdc..98d46e607 100644
---- a/tests/helpers/test_images.py
-+++ b/tests/helpers/test_images.py
-@@ -570,7 +570,7 @@ def _create_mp3_with_cover(track_path: str, cover_path: str) -> None:
-     """Create a short mp3 file with the given image embedded as cover art."""
-     subprocess.run(  # noqa: S603
-         [  # noqa: S607
--            "ffmpeg",
-+            "@ffmpeg@",
-             "-y",
-             "-hide_banner",
-             "-loglevel",
-diff --git a/tests/helpers/test_tags.py b/tests/helpers/test_tags.py
-index e21c760ea..ae3eb0493 100644
---- a/tests/helpers/test_tags.py
-+++ b/tests/helpers/test_tags.py
-@@ -130,8 +130,8 @@ async def test_async_parse_tags_decodes_missing_duration(monkeypatch: pytest.MonkeyPatch) -> None:
-     result = await tags.async_parse_tags("https://example.com/audio", require_duration=True)
- 
-     assert result.duration == 201.25
-     decoder_args = factory.call_args.args[0]
--    assert decoder_args[0] == "ffmpeg"
-+    assert decoder_args[0].endswith("/ffmpeg")
-     assert decoder_args[decoder_args.index("-rw_timeout") + 1] == "10000000"
-     assert decoder_args.index("-rw_timeout") < decoder_args.index("-i")
-     processes[1].communicate.assert_awaited_once_with(timeout=tags.FFMPEG_DURATION_TIMEOUT)
-@@ -154,5 +154,5 @@ async def test_async_parse_tags_reaps_hanging_process(
-     }
- 
-     async def start_process(*args: str, **kwargs: Any) -> asyncio.subprocess.Process:
--        hanging = args[0] == command
-+        hanging = pathlib.Path(args[0]).name == command
-         code = "import time; time.sleep(60)" if hanging else f"print({json.dumps(raw)!r})"
diff --git a/pkgs/by-name/mu/music-assistant/frontend.nix b/pkgs/by-name/mu/music-assistant/frontend.nix
index 4c02909a61c2..94ce237f857d 100644
--- a/pkgs/by-name/mu/music-assistant/frontend.nix
+++ b/pkgs/by-name/mu/music-assistant/frontend.nix
@@ -1,20 +1,19 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchurl,
   music-assistant,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "music-assistant-frontend";
-  version = "2.17.297.post1";
+  version = "2.17.405.post1";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "music_assistant_frontend";
-    inherit version;
-    hash = "sha256-52iGo3vB23xz9oMSRgkAgPHIeiGzrWHYDbnTiyAYuzU=";
+  src = fetchurl {
+    url = "https://github.com/music-assistant/frontend/releases/download/${version}/music_assistant_frontend-${version}.tar.gz";
+    hash = "sha256-xr4Era5cBfnJYCZe8E8okGjJ/hCH574WTeqhiUIY/o8=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 8c569580728e..2fcc79179820 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -4,11 +4,10 @@
   airplay-cli,
   python3Packages,
   fetchFromGitHub,
-  fetchpatch,
-  ffmpeg_7-headless,
+  ffmpeg-headless,
+  gitMinimal,
   nixosTests,
   openssl,
-  replaceVars,
   writableTmpDirAsHomeHook,
   providers ? [ ],
 }:
@@ -16,21 +15,10 @@
 let
   pythonPackages = python3Packages.overrideScope (
     final: prev: {
-      # TODO: package properly when no longer using a fork
-      aiolibdatachannel = final.callPackage ./aiolibdatachannel.nix { };
-
-      # mcp v2 breaks fastmcp-slim
-      mcp = final.mcp_1;
-
       music-assistant-frontend = final.callPackage ./frontend.nix { };
 
-      music-assistant-models = prev.music-assistant-models.overridePythonAttrs (oldAttrs: {
-        version = "1.1.205";
-
-        src = oldAttrs.src.override {
-          hash = "sha256-4pUBsUrH4mzsOvjOMHwEkfnhMfLweb+JK/v4mAimA+0=";
-        };
-      });
+      # Radios 2 handles client errors and retries differently.
+      radios = prev.radios_0;
     }
   );
 
@@ -40,12 +28,12 @@ let
   chardet = pythonPackages.chardet.overridePythonAttrs (
     { src, meta, ... }:
     let
-      version = "7.6.0";
+      version = "7.7.0";
     in
     {
       inherit version;
       src = src.override {
-        hash = "sha256-7xloMYaoAB1uwj4/5KK8PFd/mjXTgMFjS0SGW7Rrynw=";
+        hash = "sha256-AwyQ5+vNMINdkJBHHq8dBa4br3TA4hpYMK9E82zrC6U=";
       };
 
       nativeCheckInputs = with pythonPackages; [
@@ -58,7 +46,7 @@ let
             owner = "chardet";
             repo = "test-data";
             tag = version;
-            hash = "sha256-kgD/fCxVuxgn6x2JVf4ij8ptzRi7AfqswccQ0akWL0s=";
+            hash = "sha256-JZjRfUb+8a1crXbCxmcT2ZzWvNt+Ln6fM0c18kUrDsY=";
           }
         } tests/data
       '';
@@ -75,6 +63,25 @@ let
   providerDependencies = lib.concatMap (
     provider: (providerPackages.${provider} pythonPackages)
   ) providers;
+
+  unavailableProviders = [
+    "bandcamp"
+    "bbc_sounds"
+    "deezer"
+    "filesystem_yandex_disk"
+    "genius_lyrics"
+    "hue_entertainment"
+    "ibroadcast"
+    "lifx_entertainment"
+    "nicovideo"
+    "qqmusic"
+    "samsung_wam"
+    "siriusxm"
+    "yandex_music"
+    "yandex_station"
+    "yandex_ynison"
+    "zvuk_music"
+  ];
 in
 
 assert
@@ -82,40 +89,26 @@ assert
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "music-assistant";
-  version = "2.10.16";
+  version = "2.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "server";
     tag = finalAttrs.version;
-    hash = "sha256-Xz9WqN4bT9Tv5ULIDfDkrZnI5AK3aqC8VRxFhw4Zh6A=";
+    hash = "sha256-so0c6DNJlSKA27KbiibabHTnHbnTzruoKL+/tIF4AVU=";
   };
 
   patches = [
-    # Fix streams tests leaking a raised log level into other tests
-    # https://github.com/music-assistant/server/pull/6344
-    (fetchpatch {
-      url = "https://github.com/music-assistant/server/commit/28a25af1674cb9a72cc9f6a9fb8faf6632857222.patch";
-      hash = "sha256-sOF1RTt8+DJ10+pMYFuwgdq00FQ9XVWSYfX8qexYP48=";
-    })
-
-    (replaceVars ./ffmpeg.patch {
-      ffmpeg = lib.getExe' ffmpeg_7-headless "ffmpeg";
-      ffprobe = lib.getExe' ffmpeg_7-headless "ffprobe";
-    })
-
     # Look up librespot from PATH at runtime
     ./librespot.patch
 
-    # Look up shairport-sync from PATH at runtime
-    ./shairport-sync.patch
-
     # Look up cliairplay from PATH at runtime
     ./cliairplay.patch
 
     # Disable interactive dependency resolution, which clashes with the immutable Python environment
     ./dont-install-deps.patch
+    ./community-dependency-paths.patch
 
     # Fix running the built-in snapcast server
     ./builtin-snapcast-server.patch
@@ -130,18 +123,37 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     # E   IndexError: tuple index out of range
     ./fix-webserver-tests-in-sandbox.patch
 
+    ./test-fixtures.patch
+
     # As providers must be configured through the nixos module, there is no gain
     # if Music Assistant tries to enable some of them without the proper dependencies.
     ./disable-default-provider.diff
   ];
 
   postPatch = ''
+    models_version=$(grep -oP '"music-assistant-models==\K[^"]+' pyproject.toml)
+    if [[ $models_version != ${pythonPackages.music-assistant-models.version} ]]; then
+      echo "Our music-assistant-models version ${pythonPackages.music-assistant-models.version} is not matching upstream $models_version, please update it!"
+      exit 5
+    fi
+
+    airplay_cli_version=$(grep -oP 'CLIAIRPLAY_VERSION=v\K[0-9]+\.[0-9]+\.[0-9]+' Dockerfile)
+    if [[ $airplay_cli_version != ${airplay-cli.version} ]]; then
+      echo "Our airplay-cli version ${airplay-cli.version} is not matching upstream $airplay_cli_version, please update it!"
+      exit 5
+    fi
+
+    # Remove the aiolibdatachannel substitution after 2.11.1 as this is no longer pinned to source.
     substituteInPlace pyproject.toml \
       --replace-fail "0.0.0" "${finalAttrs.version}" \
-      --replace-fail "==" ">="
+      --replace-fail "==" ">=" \
+      --replace-fail "aiolibdatachannel @ git+https://github.com/music-assistant/aiolibdatachannel@950e7f0fef33000e701bae48e4872913cebbcc9a" "aiolibdatachannel>=${pythonPackages.aiolibdatachannel.version}"
+
+    substituteInPlace tests/providers/ytmusic/test_ytmusic.py \
+      --replace-fail '        patch.object(provider, "_install_packages", AsyncMock()),' ""
 
     rm -rv \
-      music_assistant/providers/airplay_receiver/bin/{build_binaries.sh,shairport-sync-*} \
+      music_assistant/providers/airplay_receiver/bin/shairport-sync-* \
       music_assistant/providers/spotify/bin/librespot-*
 
     found_bins=$(find music_assistant/ -wholename '*/bin/*' -type f -executable -print0 | tr '\0' ' ')
@@ -149,21 +161,24 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       echo "Found binaries that should be replaced with packages built from source: $found_bins"
       exit 2
     fi
-
-    airplay_cli_version=$(grep -oP 'CLIAIRPLAY_VERSION=v\K[0-9]+\.[0-9]+\.[0-9]+' Dockerfile)
-    if [[ $airplay_cli_version != ${airplay-cli.version} ]]; then
-      echo "Our airplay-cli version ${airplay-cli.version} is not matching upstream $airplay_cli_version, please update it!"
-      exit 5
-    fi
   '';
 
   build-system = with pythonPackages; [
     setuptools
   ];
 
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ ffmpeg-headless ])
+  ];
+
   pythonRelaxDeps = [
     "aiosqlite"
     "cryptography"
+    "gql"
+    "python-slugify"
     "torch"
   ];
 
@@ -190,8 +205,10 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       chardet
       colorlog
       cryptography
+      defusedxml
       getmac
       gql
+      hass-client
       ifaddr
       librosa
       markdownify
@@ -215,10 +232,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       unidecode
       xmltodict
       zeroconf
-
-      # Used in music_assistant/controllers/webserver/helpers/auth_providers.py
-      # but somehow not part of pyproject.toml
-      hass-client
     ]
     ++ gql.optional-dependencies.all
     ++ pyjwt.optional-dependencies.crypto;
@@ -237,35 +250,42 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   nativeCheckInputs =
     with pythonPackages;
     [
+      ffmpeg-headless
+      gitMinimal
       openssl
       pytest9_0CheckHook
+      uv
       writableTmpDirAsHomeHook
     ]
     ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies
     ++ (lib.concatMap (provider: providerPackages.${provider} pythonPackages) [
       "acoustid_lookup"
       "airplay"
+      "alexa"
+      "amplipi"
       "apple_music"
       "audible"
       "audiobookshelf"
       "bluesound"
       "chromecast"
       "dlna"
-      "fastmcp_server"
       "filesystem_google_drive"
       "filesystem_onedrive"
       "fully_kiosk"
       "heos"
       "jellyfin"
+      "lastfm_scrobble"
+      "listenbrainz_scrobble"
       "local_audio"
       "mpd"
-      "msx_bridge"
       "musiccast"
       "opensubsonic"
+      "overcast"
       "plex"
       "plex_connect"
       "profiler"
-      "sendspin"
+      "radiobrowser"
+      "roku_media_assistant"
       "sendspin"
       "smart_fades"
       "snapcast"
@@ -276,57 +296,53 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       "soundcloud"
       "spotify"
       "squeezelite"
+      "storytel"
       "tidal"
       "vban_receiver"
       "wiim"
+      "yoto"
       "ytmusic"
     ]);
 
   preCheck = ''
     export NUMBA_CACHE_DIR=$(mktemp -d)
+    export MA_TEST_UNAVAILABLE_PROVIDERS="${lib.concatStringsSep " " unavailableProviders}"
 
     # required for smart_fades tests
     mkdir -p $HOME/.cache/torch/hub/checkpoints/
     cp ${pythonPackages.beat-this.passthru.small0Ckpt} $HOME/.cache/torch/hub/checkpoints/beat_this-small0.ckpt
   '';
 
-  disabledTestPaths = [
-    # provider is missing dependencies
-    "tests/providers/amplipi"
-    "tests/providers/bandcamp"
-    "tests/providers/bbc_sounds"
-    "tests/providers/deezer"
-    "tests/providers/genius_lyrics"
-    "tests/providers/hue_entertainment"
-    "tests/providers/ibroadcast"
-    "tests/providers/kion_music"
-    "tests/providers/nicovideo"
-    "tests/providers/qqmusic"
-    "tests/providers/siriusxm"
-    "tests/providers/stream_limits"
-    "tests/providers/yandex_music"
-    "tests/providers/yandex_smarthome"
-    "tests/providers/yandex_station"
-    "tests/providers/yandex_ynison"
-    "tests/providers/zvuk_music"
-    # hue_entertainment is not packaged
-    "tests/controllers/config/test_setup_flows.py::test_hue_pairing_flow_retry_then_success"
-    # Our patches break this test
-    "tests/helpers/test_util.py::TestLoadProviderModule"
-    "tests/providers/airplay/test_helpers.py::test_get_cli_binary_uses_release_asset_name"
-    "tests/providers/ytmusic/test_ytmusic.py::test_install_packages"
-    # We do not have a full git repo to work with
-    "tests/scripts/test_release_workflow.py"
-    # timing sensitive
-    "tests/controllers/music/test_music_migrations.py::test_migrate_database_backfills_external_id_lookup"
-    # AssertionError: playback loop stalled (appears to be a race)
-    "tests/providers/sendspin/test_dsp_channel_alignment.py"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
-    # RuntimeError: failed to initialize QNNPACK
-    # TODO: revisit with 2.11.0
-    "tests/providers/smart_fades/test_provider.py"
-  ];
+  disabledTestPaths =
+    map (provider: "tests/providers/${provider}") unavailableProviders
+    ++ [
+      # These require unpackaged providers.
+      "tests/controllers/config/test_setup_flows.py::test_hue_pairing_flow_retry_then_success"
+      "tests/models/test_player_offered_formats.py::test_formats_of_a_samsung_wam_speaker"
+      # Our patches break this test
+      "tests/helpers/test_util.py::TestLoadProviderModule"
+      "tests/providers/airplay/test_helpers.py::test_get_cli_binary_uses_release_asset_name"
+      # These require the upstream Widevine fixture format.
+      "tests/providers/apple_music/test_live_radio.py::test_only_a_refusal_is_the_stream_limit_of_the_account"
+      "tests/providers/apple_music/test_live_radio.py::test_a_license_is_asked_like_apple_s_own_client"
+      "tests/providers/apple_music/test_streaming.py::test_library_track_with_key_server_uses_the_widevine_path"
+      "tests/providers/apple_music/test_streaming.py::test_library_track_is_licensed_under_the_purchase_adam_id"
+      "tests/providers/apple_music/test_streaming.py::test_catalog_track_still_licenses_under_its_own_id"
+      "tests/providers/apple_music/test_streaming.py::test_the_license_request_says_whether_the_song_is_a_library_song"
+      # Upstream tests for the updater removed by dont-install-deps.patch
+      "tests/providers/ytmusic/test_ytmusic.py::test_install_packages_"
+      # We do not have a full git repo to work with
+      "tests/scripts/test_release_workflow.py"
+      # timing sensitive
+      "tests/controllers/music/test_music_migrations.py::test_migrate_database_backfills_external_id_lookup"
+      # AssertionError: playback loop stalled (appears to be a race)
+      "tests/providers/sendspin/test_dsp_channel_alignment.py"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+      # RuntimeError: failed to initialize QNNPACK
+      # TODO: revisit with 2.11.0
+      "tests/providers/smart_fades/test_provider.py"
+    ];
 
   pythonImportsCheck = [ "music_assistant" ];
 
diff --git a/pkgs/by-name/mu/music-assistant/test-fixtures.patch b/pkgs/by-name/mu/music-assistant/test-fixtures.patch
new file mode 100644
index 000000000000..9e774af394f4
--- /dev/null
+++ b/pkgs/by-name/mu/music-assistant/test-fixtures.patch
@@ -0,0 +1,209 @@
+diff --git a/music_assistant/testing.py b/music_assistant/testing.py
+--- a/music_assistant/testing.py
++++ b/music_assistant/testing.py
+@@ -99,6 +99,10 @@ async def full_mass_context(
+             "music_assistant.controllers.discovery.controller.AsyncServiceBrowser",
+             return_value=mock_browser,
+         ),
++        patch(
++            "music_assistant.controllers.discovery.controller.AddressResolver",
++            return_value=MagicMock(async_request=AsyncMock(), addresses_by_version=lambda _: []),
++        ),
+         # the Sendspin server runs its own zeroconf instance: keep it off the network,
+         # its mDNS probing alone also holds up every boot for over a second
+         patch("aiosendspin.server.server.AsyncZeroconf", return_value=_create_mock_zeroconf()),
+diff --git a/tests/integration/conftest.py b/tests/integration/conftest.py
+--- a/tests/integration/conftest.py
++++ b/tests/integration/conftest.py
+@@ -130,6 +130,10 @@ async def e2e_mass(tmp_path: pathlib.Path) -> AsyncGenerator[MusicAssistant]:
+             "music_assistant.controllers.discovery.controller.AsyncServiceBrowser",
+             return_value=NonCallableMagicMock(),
+         ),
++        patch(
++            "music_assistant.controllers.discovery.controller.AddressResolver",
++            return_value=MagicMock(async_request=AsyncMock(), addresses_by_version=lambda _: []),
++        ),
+         # the Sendspin server runs its own zeroconf instance
+         patch("aiosendspin.server.server.AsyncZeroconf", return_value=_create_mock_zeroconf()),
+         patch(
+diff --git a/tests/controllers/community_catalog/conftest.py b/tests/controllers/community_catalog/conftest.py
+--- a/tests/controllers/community_catalog/conftest.py
++++ b/tests/controllers/community_catalog/conftest.py
+@@ -207,4 +207,10 @@
+ 
++@pytest.fixture(autouse=True)
++def use_nightly_catalog(monkeypatch: pytest.MonkeyPatch) -> None:
++    """Use the source-tree version expected by the fixture index."""
++    monkeypatch.setattr("music_assistant.mass.MASS_VERSION", "0.0.0")
++
++
+ @pytest.fixture
+ async def registry(monkeypatch: pytest.MonkeyPatch, tls: Tls) -> AsyncGenerator[Registry]:
+     """Serve the fixture index over https at the address the server reads the index from."""
+diff --git a/tests/test_provider_manifests.py b/tests/test_provider_manifests.py
+--- a/tests/test_provider_manifests.py
++++ b/tests/test_provider_manifests.py
+@@ -4,6 +4,7 @@
+
+ import importlib
+ import json
++import os
+ import pathlib
+ import sys
+ from typing import TYPE_CHECKING
+@@ -152,9 +153,11 @@
+     :param provider_types: The provider types to return the domains of.
+     """
++    unavailable = set(os.environ.get("MA_TEST_UNAVAILABLE_PROVIDERS", "").split())
+     return sorted(
+         path.parent.name
+         for path in pathlib.Path(mass_module.PROVIDERS_PATH).glob("*/manifest.json")
+-        if json.loads(path.read_text())["type"] in provider_types
++        if path.parent.name not in unavailable
++        and json.loads(path.read_text())["type"] in provider_types
+     )
+
+
+diff --git a/tests/models/test_player_provider.py b/tests/models/test_player_provider.py
+--- a/tests/models/test_player_provider.py
++++ b/tests/models/test_player_provider.py
+@@ -113,12 +113,13 @@
+ # Imports every player provider of the tree and prints how many provider classes that
+ # gave, followed by the name of each class that replaces the feature set of the base class.
+ _FIND_FEATURE_OVERRIDES = """
+-import importlib, json, pathlib
++import importlib, json, os, pathlib
+ import music_assistant.providers as providers
+ from music_assistant.models.player_provider import PlayerProvider
+
++unavailable = set(os.environ.get("MA_TEST_UNAVAILABLE_PROVIDERS", "").split())
+ for manifest in sorted(pathlib.Path(providers.__path__[0]).glob("*/manifest.json")):
+-    if json.loads(manifest.read_text())["type"] == "player":
++    if manifest.parent.name not in unavailable and json.loads(manifest.read_text())["type"] == "player":
+         importlib.import_module(f"music_assistant.providers.{manifest.parent.name}")
+
+ def subclasses(cls):
+diff --git a/tests/controllers/config/test_playback_method_entry.py b/tests/controllers/config/test_playback_method_entry.py
+--- a/tests/controllers/config/test_playback_method_entry.py
++++ b/tests/controllers/config/test_playback_method_entry.py
+@@ -22,5 +22,4 @@
+ from music_assistant.providers.alexa import AlexaPlayer
+ from music_assistant.providers.amplipi.player import AmpliPiZonePlayer
+-from music_assistant.providers.samsung_wam.player import WamPlayer
+ from music_assistant.providers.sonos.player import SonosPlayer
+ from music_assistant.providers.sync_group.constants import SGP_PREFIX
+@@ -295,5 +294,4 @@
+     [
+         ("sonos", SonosPlayer, QUEUE_FEATURES),
+-        ("samsung_wam", WamPlayer, NO_QUEUE_FEATURES),
+         ("amplipi", AmpliPiZonePlayer, NO_QUEUE_FEATURES),
+         ("alexa", AlexaPlayer, NO_QUEUE_FEATURES),
+diff --git a/tests/models/test_player_offered_formats.py b/tests/models/test_player_offered_formats.py
+--- a/tests/models/test_player_offered_formats.py
++++ b/tests/models/test_player_offered_formats.py
+@@ -33,5 +33,4 @@
+ from music_assistant.providers.raumfeld.player import RaumfeldPlayer
+ from music_assistant.providers.roku_media_assistant.player import MediaAssistantPlayer
+-from music_assistant.providers.samsung_wam.player import WamPlayer
+ from music_assistant.providers.sendspin.player import (
+     SendspinSourcePlayer,
+@@ -46,5 +45,4 @@
+ from music_assistant.providers.wiim.linkplay_player import LinkPlayPlayer
+ from music_assistant.providers.wiim.player import WiimPlayer
+-from music_assistant.providers.yandex_station.player import YandexStationPlayer
+ from tests.common import offered_formats, pairs_of_every_codec
+ from tests.models.offered_formats_rig import (
+@@ -94,5 +92,4 @@
+     pytest.param(WiimPlayer, {}, DEFAULT_LEVELS, UNCOMPRESSED, id="wiim"),
+     pytest.param(LinkPlayPlayer, {}, DEFAULT_LEVELS, UNCOMPRESSED, id="wiim_linkplay"),
+-    pytest.param(YandexStationPlayer, {}, DEFAULT_LEVELS, UNCOMPRESSED, id="yandex_station"),
+     pytest.param(DemoPlayer, {}, DEFAULT_LEVELS, UNCOMPRESSED, id="demo"),
+ ]
+@@ -293,4 +290,6 @@
+ def test_formats_of_a_samsung_wam_speaker() -> None:
+     """A Samsung speaker plays every codec in up to 192 kHz/24 bit."""
++    from music_assistant.providers.samsung_wam.player import WamPlayer
++
+     protocol = WamPlayer(_provider(), "192.168.1.5", "uuid:1", "aa:bb:cc:dd:ee:ff", MagicMock())
+     store_protocol_config(protocol, EVERY_OPTION)
+diff --git a/tests/models/test_player_playback_method.py b/tests/models/test_player_playback_method.py
+--- a/tests/models/test_player_playback_method.py
++++ b/tests/models/test_player_playback_method.py
+@@ -33,5 +33,4 @@
+ from music_assistant.providers.raumfeld.player import RaumfeldPlayer
+ from music_assistant.providers.roku_media_assistant.player import MediaAssistantPlayer
+-from music_assistant.providers.samsung_wam.player import WamPlayer
+ from music_assistant.providers.sendspin.multi_channel import SendspinMultiChannelPlayer
+ from music_assistant.providers.sendspin.player import SendspinPlayer
+@@ -43,5 +42,4 @@
+ from music_assistant.providers.universal_group.player import UniversalGroupPlayer
+ from music_assistant.providers.wiim.player import WiimPlayer
+-from music_assistant.providers.yandex_station.player import YandexStationPlayer
+ from tests.common import MockProtocol, MockProvider
+
+@@ -293,5 +291,4 @@
+         id="roku",
+     ),
+-    pytest.param(WamPlayer, NO_QUEUE_FEATURES, {CONTINUOUS}, CONTINUOUS, id="samsung_wam"),
+     pytest.param(
+         SendspinPlayer,
+@@ -349,11 +346,4 @@
+         id="wiim",
+     ),
+-    pytest.param(
+-        YandexStationPlayer,
+-        NO_QUEUE_FEATURES,
+-        {TRACK_BY_TRACK, CONTINUOUS},
+-        CONTINUOUS,
+-        id="yandex_station",
+-    ),
+     pytest.param(DemoPlayer, NO_QUEUE_FEATURES, {CONTINUOUS}, CONTINUOUS, id="demo"),
+ ]
+diff --git a/tests/models/test_player_playback_quality_defaults.py b/tests/models/test_player_playback_quality_defaults.py
+--- a/tests/models/test_player_playback_quality_defaults.py
++++ b/tests/models/test_player_playback_quality_defaults.py
+@@ -35,5 +35,4 @@
+ from music_assistant.providers.raumfeld.player import RaumfeldPlayer
+ from music_assistant.providers.roku_media_assistant.player import MediaAssistantPlayer
+-from music_assistant.providers.samsung_wam.player import WamPlayer
+ from music_assistant.providers.sendspin.multi_channel import SendspinMultiChannelPlayer
+ from music_assistant.providers.sendspin.player import (
+@@ -50,5 +49,4 @@
+ from music_assistant.providers.wiim.linkplay_player import LinkPlayPlayer
+ from music_assistant.providers.wiim.player import WiimPlayer
+-from music_assistant.providers.yandex_station.player import YandexStationPlayer
+
+ UNCOMPRESSED = PlaybackQuality.LOSSLESS_UNCOMPRESSED
+@@ -114,5 +112,4 @@
+     pytest.param(RaumfeldPlayer, {}, LOSSLESS, FLAC, FLAC, MP3, FLAC, id="raumfeld"),
+     pytest.param(MediaAssistantPlayer, {}, UNCOMPRESSED, WAV, WAV, MP3, WAV, id="roku"),
+-    pytest.param(WamPlayer, {}, UNCOMPRESSED, WAV, WAV, MP3, WAV, id="samsung_wam"),
+     # a Sendspin client declares its own formats; without a connected client there are none
+     pytest.param(SendspinPlayer, {"api": MagicMock()}, LOSSLESS, *[FLAC] * 4, id="sendspin"),
+@@ -182,5 +179,4 @@
+     ),
+     pytest.param(WiimPlayer, {}, UNCOMPRESSED, WAV, WAV, MP3, WAV, id="wiim"),
+-    pytest.param(YandexStationPlayer, {}, UNCOMPRESSED, WAV, WAV, MP3, WAV, id="yandex_station"),
+     # no playback quality setting and never streamed in a codec of their own
+     pytest.param(SyncGroupPlayer, {}, UNCOMPRESSED, WAV, WAV, MP3, WAV, id="sync_group"),
+@@ -236,5 +232,4 @@
+         (RaumfeldPlayer, "lossless_compressed", FLAC),
+         (MediaAssistantPlayer, "compressed", MP3),
+-        (WamPlayer, "lossless_compressed", FLAC),
+     ],
+ )
+diff --git a/tests/providers/stream_limits/test_stream_limits.py b/tests/providers/stream_limits/test_stream_limits.py
+--- a/tests/providers/stream_limits/test_stream_limits.py
++++ b/tests/providers/stream_limits/test_stream_limits.py
+@@ -10,5 +10,4 @@
+ from music_assistant.providers.apple_music.provider import AppleMusicProvider
+ from music_assistant.providers.ard_audiothek import ARDAudiothek
+-from music_assistant.providers.bbc_sounds import BBCSoundsProvider
+ from music_assistant.providers.filesystem_local import LocalFileSystemProvider
+ from music_assistant.providers.internet_archive.provider import InternetArchiveProvider
+@@ -63,5 +62,4 @@
+         ABCRadioProvider,
+         ARDAudiothek,
+-        BBCSoundsProvider,
+         InternetArchiveProvider,
+         ITunesPodcastsProvider,
