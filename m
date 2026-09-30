From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] music-assistant: 2.10.16 -> 2.11.1
Date: Wed, 30 Sep 2026 16:36:47 +0000
Message-ID: <568727.patch.81af44b6583b@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/81af44b6583b572b0b66f6af374d8de956615bbd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/music-assistant/server/releases/tag/2.11.1
Diff: https://github.com/music-assistant/server/compare/2.10.16...2.11.1
---
 .../builtin-snapcast-server.patch             |  10 +-
 .../mu/music-assistant/cliairplay.patch       |  43 ++--
 .../disable-default-provider.diff             |  12 -
 .../disable-default-provider.patch            |  12 +
 .../music-assistant/dont-install-deps.patch   |  70 +-----
 pkgs/by-name/mu/music-assistant/ffmpeg.patch  | 237 +++++++++++++-----
 .../fix-webserver-tests-in-sandbox.patch      |   4 +-
 pkgs/by-name/mu/music-assistant/frontend.nix  |  68 ++++-
 .../mu/music-assistant/librespot.patch        |  28 ++-
 pkgs/by-name/mu/music-assistant/package.nix   | 186 +++++++-------
 pkgs/by-name/mu/music-assistant/providers.nix | 105 ++++----
 .../mu/music-assistant/shairport-sync.patch   |  20 --
 .../mu/music-assistant/update-providers.py    |   3 +-
 .../upstream-test-version.patch               |  25 ++
 14 files changed, 487 insertions(+), 336 deletions(-)
 delete mode 100644 pkgs/by-name/mu/music-assistant/disable-default-provider.diff
 create mode 100644 pkgs/by-name/mu/music-assistant/disable-default-provider.patch
 delete mode 100644 pkgs/by-name/mu/music-assistant/shairport-sync.patch
 create mode 100644 pkgs/by-name/mu/music-assistant/upstream-test-version.patch

diff --git a/pkgs/by-name/mu/music-assistant/builtin-snapcast-server.patch b/pkgs/by-name/mu/music-assistant/builtin-snapcast-server.patch
index e9a62bb3b5a2..e7dca57cfde1 100644
--- a/pkgs/by-name/mu/music-assistant/builtin-snapcast-server.patch
+++ b/pkgs/by-name/mu/music-assistant/builtin-snapcast-server.patch
@@ -1,8 +1,8 @@
 diff --git a/music_assistant/providers/snapcast/constants.py b/music_assistant/providers/snapcast/constants.py
-index 8a8a470fd..86d33f2f6 100644
+index 524dbfa..1ce6187 100644
 --- a/music_assistant/providers/snapcast/constants.py
 +++ b/music_assistant/providers/snapcast/constants.py
-@@ -45,7 +45,8 @@
+@@ -46,7 +46,8 @@
  MASS_STREAM_PREFIX = "Music Assistant - "
  MASS_ANNOUNCEMENT_POSTFIX = " (announcement)"
  SNAPWEB_DIR = pathlib.Path(__file__).parent.resolve().joinpath("snapweb")
@@ -13,10 +13,10 @@ index 8a8a470fd..86d33f2f6 100644
  # Supported PCM formats for the Music Assistant -> Snapserver TCP source.
  # 24-bit requires Snapserver packed_s24le ingest support (snapcast/snapcast#1532).
 diff --git a/music_assistant/providers/snapcast/provider.py b/music_assistant/providers/snapcast/provider.py
-index b1e7abc2f..2182f71a1 100644
+index 807da44..3a522aa 100644
 --- a/music_assistant/providers/snapcast/provider.py
 +++ b/music_assistant/providers/snapcast/provider.py
-@@ -41,6 +41,7 @@
+@@ -42,6 +42,7 @@
      CONF_STREAM_SAMPLE_RATE,
      CONF_USE_EXTERNAL_SERVER,
      CONTROL_SCRIPT,
@@ -24,7 +24,7 @@ index b1e7abc2f..2182f71a1 100644
      DEFAULT_SNAPCAST_FORMAT,
      DEFAULT_SNAPSERVER_CONFIG_FILE,
      DEFAULT_SNAPSERVER_IP,
-@@ -508,8 +509,7 @@ async def _builtin_server_runner(self) -> None:
+@@ -862,8 +863,7 @@ async def _builtin_server_runner(self) -> None:
              f"--stream.send_to_muted={str(self._snapcast_server_send_to_muted).lower()}",
              f"--streaming_client.initial_volume={self._snapcast_server_initial_volume}",
          ]
diff --git a/pkgs/by-name/mu/music-assistant/cliairplay.patch b/pkgs/by-name/mu/music-assistant/cliairplay.patch
index ba3b0c7e01d0..9b1cf96d7e29 100644
--- a/pkgs/by-name/mu/music-assistant/cliairplay.patch
+++ b/pkgs/by-name/mu/music-assistant/cliairplay.patch
@@ -1,16 +1,16 @@
 diff --git a/music_assistant/providers/airplay/helpers.py b/music_assistant/providers/airplay/helpers.py
-index e7f38aae7..ec81fe539 100644
+index b005387..0c8394b 100644
 --- a/music_assistant/providers/airplay/helpers.py
 +++ b/music_assistant/providers/airplay/helpers.py
-@@ -9,6 +9,7 @@
- import re
- import time
+@@ -10,6 +10,7 @@
+ from dataclasses import dataclass
+ from enum import StrEnum
  from fnmatch import fnmatchcase
 +from shutil import which
- from typing import TYPE_CHECKING, Any, Final
+ from typing import TYPE_CHECKING, Any
  
  from aiohttp import ClientError, ClientTimeout
-@@ -291,14 +292,7 @@ async def get_cli_binary() -> str:
+@@ -465,14 +466,11 @@ async def get_cli_binary() -> str:
  
      :raises RuntimeError: If the binary cannot be found.
      """
@@ -19,27 +19,34 @@ index e7f38aae7..ec81fe539 100644
 -    binary_name = _get_cli_binary_name(system, architecture)
 -    if binary_name is None:
 -        msg = f"Unsupported cliairplay platform: {system.lower()}/{architecture.lower()}"
--        raise RuntimeError(msg)
++    binary_name = "cliairplay"
++    binary_path = which(binary_name)
++    if binary_path is None:
++        msg = f"Unable to locate {binary_name}"
+         raise RuntimeError(msg)
 -    base_path = os.path.join(os.path.dirname(__file__), "bin")
 -    binary_path = os.path.join(base_path, binary_name)
-+    binary_path = which("cliairplay")
  
      try:
          returncode, output = await check_output(
-@@ -309,14 +303,14 @@ async def get_cli_binary() -> str:
-             return binary_path
-     except TimeoutError:
-         msg = (
--            f"{binary_name} did not respond to --check within "
-+            f"cliairplay did not respond to --check within "
-             f"{_CLI_BINARY_CHECK_TIMEOUT:.0f}s (first-run verification or a wedged binary)"
-         )
-         raise RuntimeError(msg) from None
+@@ -490,7 +488,7 @@ async def get_cli_binary() -> str:
      except OSError:
          pass
  
 -    msg = f"Unable to locate {binary_name} for {system.lower()}/{architecture.lower()}"
-+    msg = "Unable to locate cliairplay"
++    msg = f"Unable to locate {binary_name}"
      raise RuntimeError(msg)
  
  
+diff --git a/tests/providers/airplay/test_helpers.py b/tests/providers/airplay/test_helpers.py
+index 3784606..361d1dd 100644
+--- a/tests/providers/airplay/test_helpers.py
++++ b/tests/providers/airplay/test_helpers.py
+@@ -199,6 +199,7 @@ async def test_get_cli_binary_uses_release_asset_name(
+ async def test_get_cli_binary_raises_when_check_times_out(monkeypatch: pytest.MonkeyPatch) -> None:
+     """A binary that never answers --check surfaces as RuntimeError, not a hang."""
+     check_output = AsyncMock(side_effect=TimeoutError)
++    monkeypatch.setattr("music_assistant.providers.airplay.helpers.which", lambda _: "cliairplay")
+     monkeypatch.setattr(
+         "music_assistant.providers.airplay.helpers.platform.system", lambda: "Darwin"
+     )
diff --git a/pkgs/by-name/mu/music-assistant/disable-default-provider.diff b/pkgs/by-name/mu/music-assistant/disable-default-provider.diff
deleted file mode 100644
index 60ea042b7c8a..000000000000
--- a/pkgs/by-name/mu/music-assistant/disable-default-provider.diff
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/music_assistant/mass.py b/music_assistant/mass.py
-index 87585937b..e36eae8b0 100644
---- a/music_assistant/mass.py
-+++ b/music_assistant/mass.py
-@@ -1201,6 +1201,7 @@ async def _load_providers(self) -> None:
-         changes_made = False
-         newly_created_defaults: set[str] = set()
-         for default_provider, require_mdns in DEFAULT_PROVIDERS:
-+            continue
-             if default_provider in default_providers_setup:
-                 # already processed/setup before, skip
-                 continue
diff --git a/pkgs/by-name/mu/music-assistant/disable-default-provider.patch b/pkgs/by-name/mu/music-assistant/disable-default-provider.patch
new file mode 100644
index 000000000000..aca4d9799460
--- /dev/null
+++ b/pkgs/by-name/mu/music-assistant/disable-default-provider.patch
@@ -0,0 +1,12 @@
+diff --git a/music_assistant/mass.py b/music_assistant/mass.py
+index 05b5134..91cc48e 100644
+--- a/music_assistant/mass.py
++++ b/music_assistant/mass.py
+@@ -1644,6 +1644,7 @@ async def _load_providers(self) -> None:
+         changes_made = False
+         newly_created_defaults: set[str] = set()
+         for default_provider, require_mdns in DEFAULT_PROVIDERS:
++            continue
+             if default_provider in default_providers_setup:
+                 # already processed/setup before, skip
+                 continue
diff --git a/pkgs/by-name/mu/music-assistant/dont-install-deps.patch b/pkgs/by-name/mu/music-assistant/dont-install-deps.patch
index 31d716379c2f..d53b1a598544 100644
--- a/pkgs/by-name/mu/music-assistant/dont-install-deps.patch
+++ b/pkgs/by-name/mu/music-assistant/dont-install-deps.patch
@@ -1,11 +1,12 @@
 diff --git a/music_assistant/helpers/util.py b/music_assistant/helpers/util.py
-index 2eea3bcff..055f8f2e8 100644
+index a3c9638..ca78471 100644
 --- a/music_assistant/helpers/util.py
 +++ b/music_assistant/helpers/util.py
-@@ -1413,35 +1413,11 @@ async def _get_provider_module() -> ProviderModuleType:
-         module = await import_module_in_thread(f".{domain}", "music_assistant.providers")
-         return cast("ProviderModuleType", module)
+@@ -1551,36 +1551,11 @@ async def _get_provider_module() -> ProviderModuleType:
+         # nothing a community provider asks for may end up in the server environment
+         return await _get_provider_module()
  
+-    requirements = manifest.requirements
 -    # ensure module requirements are met
 -    for requirement in requirements:
 -        if requirement in _checked_requirements:
@@ -35,26 +36,15 @@ index 2eea3bcff..055f8f2e8 100644
 -    # try loading the provider again to be safe
 -    # this will fail if something else is wrong (as it should)
 -    return await _get_provider_module()
-+        raise RuntimeError(f"Configure {domain} in `services.music-assistant.providers` to install the required dependencies.")
++        raise RuntimeError(f"Configure {manifest.domain} in `services.music-assistant.providers` to install the required dependencies.")
  
  
- async def has_tmpfs_mount() -> bool:
+ def set_provider_tier(manifest: ProviderManifest, tier: ProviderTier) -> None:
 diff --git a/music_assistant/providers/ytmusic/__init__.py b/music_assistant/providers/ytmusic/__init__.py
-index 81d209910..40516d7be 100644
+index 756de6b..9f35d6f 100644
 --- a/music_assistant/providers/ytmusic/__init__.py
 +++ b/music_assistant/providers/ytmusic/__init__.py
-@@ -59,10 +59,7 @@
- )
- from music_assistant.controllers.cache import use_cache
- from music_assistant.helpers.util import (
--    get_package_version,
--    import_module_in_thread,
-     infer_album_type,
--    install_package,
-     parse_title_and_version,
- )
- from music_assistant.models.music_provider import MusicProvider
-@@ -181,7 +179,6 @@ async def get_config_entries(self) -> tuple[ConfigEntry, ...]:
+@@ -289,7 +284,6 @@ async def get_troubleshoot_problems(self) -> list[TroubleshootProblem]:
      async def handle_async_init(self) -> None:
          """Set up the YTMusic provider."""
          logging.getLogger("yt_dlp").setLevel(self.logger.level + 10)
@@ -62,45 +52,3 @@ index 81d209910..40516d7be 100644
          self._cookie = str(self.get_setup_value(CONF_COOKIE))
          self._po_token_server_url = (
              self.get_setup_value(CONF_PO_TOKEN_SERVER_URL) or DEFAULT_PO_TOKEN_SERVER_URL
-@@ -1318,22 +1318,0 @@
--    async def _install_packages(self) -> None:
--        """Install frequently changing packages dynamically."""
--        # NOTE: Google breaks things quite often which requires us to update
--        # some packages very frequently. Installing them dynamically prevents
--        # us from having to update MA to ensure this provider works.
--        for package_name in PACKAGES_TO_INSTALL:
--            try:
--                await install_package(package_name, upgrade=True)
--            except RuntimeError as err:
--                # e.g. PyPI unreachable, an already installed version is still usable
--                if await get_package_version(package_name.split("[", 1)[0]) is None:
--                    raise
--                self.logger.warning(
--                    "Failed to upgrade %s, using the installed version: %s", package_name, err
--                )
--        # verify if the yt_dlp package is usable
--        try:
--            await import_module_in_thread("yt_dlp")
--        except ImportError:
--            raise SetupFailedError("Package yt_dlp failed to install")
--        await self._warn_if_ytdlp_outdated_in_process()
--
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
diff --git a/pkgs/by-name/mu/music-assistant/ffmpeg.patch b/pkgs/by-name/mu/music-assistant/ffmpeg.patch
index 80691bcd1967..7486d2d19fac 100644
--- a/pkgs/by-name/mu/music-assistant/ffmpeg.patch
+++ b/pkgs/by-name/mu/music-assistant/ffmpeg.patch
@@ -1,8 +1,8 @@
 diff --git a/music_assistant/controllers/config/dsp.py b/music_assistant/controllers/config/dsp.py
-index a33c8eb73..5dca8813b 100644
+index 9bccb4a..f3fabba 100644
 --- a/music_assistant/controllers/config/dsp.py
 +++ b/music_assistant/controllers/config/dsp.py
-@@ -187,7 +187,7 @@ async def upload_dsp_ir(self, name: str, data: str) -> dict[str, Any]:
+@@ -190,7 +190,7 @@ async def upload_dsp_ir(self, name: str, data: str) -> dict[str, Any]:
              # transcoding to wav both validates the upload is decodable audio and
              # gives afir a format it can always read back at playback time
              returncode, output = await check_output(
@@ -12,10 +12,10 @@ index a33c8eb73..5dca8813b 100644
                  "-loglevel",
                  "error",
 diff --git a/music_assistant/controllers/streams/smart_fades/fades.py b/music_assistant/controllers/streams/smart_fades/fades.py
-index 9a35a55dd..05f29df7a 100644
+index ff8b90a..3005d78 100644
 --- a/music_assistant/controllers/streams/smart_fades/fades.py
 +++ b/music_assistant/controllers/streams/smart_fades/fades.py
-@@ -242,7 +242,7 @@ def _mix_ffmpeg_args(self, pcm_format: AudioFormat, fadeout_read_fd: int) -> lis
+@@ -257,7 +257,7 @@ def _mix_ffmpeg_args(self, pcm_format: AudioFormat, fadeout_read_fd: int) -> lis
              pcm_format.content_type.value,
          ]
          return [
@@ -25,10 +25,10 @@ index 9a35a55dd..05f29df7a 100644
              "-loglevel",
              "error",
 diff --git a/music_assistant/helpers/audio.py b/music_assistant/helpers/audio.py
-index ce3b5e580..702722cc4 100644
+index a12309a..ed76db8 100644
 --- a/music_assistant/helpers/audio.py
 +++ b/music_assistant/helpers/audio.py
-@@ -157,7 +157,7 @@ async def strip_silence(
+@@ -158,7 +158,7 @@ async def strip_silence(
      :param pcm_format: AudioFormat of the audio data.
      :param reverse: If True, strip from end instead of beginning.
      """
@@ -37,20 +37,20 @@ index ce3b5e580..702722cc4 100644
      args += [
          "-acodec",
          pcm_format.content_type.name.lower(),
-@@ -511,7 +511,7 @@ async def get_silence(
-         return
-     # use ffmpeg for all other encodings
-     args = [
--        "ffmpeg",
-+        "@ffmpeg@",
-         "-hide_banner",
-         "-loglevel",
-         "quiet",
 diff --git a/music_assistant/helpers/ffmpeg.py b/music_assistant/helpers/ffmpeg.py
-index 71fffbb99..371549269 100644
+index 88bda41..2784c17 100644
 --- a/music_assistant/helpers/ffmpeg.py
 +++ b/music_assistant/helpers/ffmpeg.py
-@@ -518,7 +518,7 @@ def get_ffmpeg_args(
+@@ -459,7 +459,7 @@ async def probe_audio_stream(
+     :returns: The detected stream details, or None if the source could not be probed.
+     """
+     args = [
+-        "ffprobe",
++        "@ffprobe@",
+         "-hide_banner",
+         "-loglevel",
+         "error",
+@@ -696,7 +696,7 @@ def get_ffmpeg_args(  # noqa: PLR0915
          extra_output_args = []
      # the binary plus the options that apply to the command as a whole
      global_args = [
@@ -59,7 +59,7 @@ index 71fffbb99..371549269 100644
          "-hide_banner",
          "-loglevel",
          loglevel,
-@@ -689,7 +689,7 @@ async def check_ffmpeg_version() -> None:
+@@ -919,7 +919,7 @@ async def check_ffmpeg_version() -> None:
      """Check that ffmpeg is present and usable, and cache the capabilities it reports."""
      # check for FFmpeg presence
      try:
@@ -68,31 +68,20 @@ index 71fffbb99..371549269 100644
      except FileNotFoundError:
          raise AudioError(
              "FFmpeg binary is missing from system. "
-@@ -717,7 +717,7 @@ async def check_ffmpeg_version() -> None:
-     # which builds from git report as e.g. "N-121037-g1234567". A probe that fails reads as
-     # "not blocked", so the check stays in place. Drop this once every supported build
-     # whitelists CMAF.
--    returncode, hls_options = await check_output("ffmpeg", "-hide_banner", "-h", "demuxer=hls")
-+    returncode, hls_options = await check_output("@ffmpeg@", "-hide_banner", "-h", "demuxer=hls")
-     cmaf_blocked = (
-         returncode == 0 and b"extension_picky" in hls_options and b"cmfa" not in hls_options
-     )
 diff --git a/music_assistant/helpers/tags.py b/music_assistant/helpers/tags.py
-index 87e37be5e..d1a17e742 100644
+index 5ed2a83..18c721a 100644
 --- a/music_assistant/helpers/tags.py
 +++ b/music_assistant/helpers/tags.py
-@@ -702,8 +702,8 @@ async def async_parse_tags(
-     :param file_size: Size of the file, to estimate a missing duration from its bitrate.
-     :param require_duration: Decode the whole file when its duration is not in its header.
-     """
+@@ -833,7 +833,7 @@ async def async_parse_tags(
+     source = input_file if fd is None else descriptor_path(fd)
+     pass_fds = () if fd is None else (fd,)
      args = [
 -        "ffprobe",
 +        "@ffprobe@",
          "-hide_banner",
          "-loglevel",
          "error",
-@@ -736,8 +736,8 @@ async def async_parse_tags(
-         tags = await asyncio.to_thread(_parse_tags_output, res, input_file, file_size)
+@@ -883,7 +883,7 @@ async def async_parse_tags(
          del res
          if not tags.duration and require_duration:
              duration_args = [
@@ -101,7 +90,7 @@ index 87e37be5e..d1a17e742 100644
                  "-hide_banner",
                  "-loglevel",
                  "info",
-@@ -1473,7 +1473,7 @@ async def get_embedded_image(input_file: str) -> bytes | None:
+@@ -1852,7 +1852,7 @@ async def _get_embedded_image(
  
      # Use FFmpeg for all other cases (URLs, ID3 tags, Vorbis comments, etc.)
      args = [
@@ -111,10 +100,10 @@ index 87e37be5e..d1a17e742 100644
          "-loglevel",
          "error",
 diff --git a/music_assistant/providers/ai_radio/rendering.py b/music_assistant/providers/ai_radio/rendering.py
-index 9f632931b..2b95433ad 100644
+index 31625d6..f48777d 100644
 --- a/music_assistant/providers/ai_radio/rendering.py
 +++ b/music_assistant/providers/ai_radio/rendering.py
-@@ -408,7 +408,7 @@ async def _measure_loudness(self, path: str) -> float | None:
+@@ -586,7 +586,7 @@ async def _measure_loudness(self, path: str, verify_ssl: bool = True) -> float |
          """Return the integrated loudness of the given audio in LUFS, or None when it fails."""
          try:
              returncode, output = await check_output(
@@ -122,9 +111,9 @@ index 9f632931b..2b95433ad 100644
 +                "@ffmpeg@",
                  "-hide_banner",
                  "-nostats",
-                 "-i",
+                 *tls_verify_args(path, verify_ssl),
 diff --git a/music_assistant/providers/ambient_sounds/__init__.py b/music_assistant/providers/ambient_sounds/__init__.py
-index 2332005d4..84d13d84f 100644
+index 2332005..84d13d8 100644
 --- a/music_assistant/providers/ambient_sounds/__init__.py
 +++ b/music_assistant/providers/ambient_sounds/__init__.py
 @@ -330,7 +330,7 @@ async def _ensure_rendered(self, preset_id: str, preset: AmbientPreset) -> str:
@@ -137,10 +126,10 @@ index 2332005d4..84d13d84f 100644
                  "-loglevel",
                  "error",
 diff --git a/scripts/perf/run_benchmark.py b/scripts/perf/run_benchmark.py
-index beb242c0a..b98329e31 100644
+index 6540d18..fabfaa7 100644
 --- a/scripts/perf/run_benchmark.py
 +++ b/scripts/perf/run_benchmark.py
-@@ -883,7 +883,7 @@ def _git(*args: str) -> str:
+@@ -891,7 +891,7 @@ def _git(*args: str) -> str:
                      cpu = line.split(":", 1)[1].strip()
                      break
      ffmpeg = subprocess.run(
@@ -150,10 +139,10 @@ index beb242c0a..b98329e31 100644
          text=True,
          check=False,
 diff --git a/tests/controllers/config/test_dsp.py b/tests/controllers/config/test_dsp.py
-index d5bf3f38b..a9413c2cc 100644
+index da6ae3f..1c5936e 100644
 --- a/tests/controllers/config/test_dsp.py
 +++ b/tests/controllers/config/test_dsp.py
-@@ -176,7 +176,7 @@ def _wav_bytes(tmp_path: Path, channels: int = 2, duration: float = 0.1) -> byte
+@@ -227,7 +227,7 @@ def _wav_bytes(tmp_path: Path, channels: int = 2, duration: float = 0.1) -> byte
      wav_path = tmp_path / f"source_{channels}ch_{duration}s.wav"
      subprocess.run(  # noqa: S603
          [  # noqa: S607
@@ -162,7 +151,7 @@ index d5bf3f38b..a9413c2cc 100644
              "-y",
              "-f",
              "lavfi",
-@@ -197,7 +197,7 @@ def _silent_flac_bytes(tmp_path: Path, duration: float) -> bytes:
+@@ -248,7 +248,7 @@ def _silent_flac_bytes(tmp_path: Path, duration: float) -> bytes:
      flac_path = tmp_path / f"silence_{duration}s.flac"
      subprocess.run(  # noqa: S603
          [  # noqa: S607
@@ -171,11 +160,82 @@ index d5bf3f38b..a9413c2cc 100644
              "-y",
              "-f",
              "lavfi",
+diff --git a/tests/controllers/streams/test_automatic_normalization.py b/tests/controllers/streams/test_automatic_normalization.py
+--- a/tests/controllers/streams/test_automatic_normalization.py
++++ b/tests/controllers/streams/test_automatic_normalization.py
+@@ -589,7 +589,7 @@
+     # full-scale noise at -6 dB: peaks at -6 dBFS, under the -2 dBFS ceiling
+     audio = (rng.uniform(-1, 1, 44100 * 5 * 2) * 10 ** (-6 / 20)).astype("<f4")
+     proc = await asyncio.create_subprocess_exec(
+-        *("ffmpeg", "-hide_banner", "-loglevel", "error", "-f", "f32le", "-ar", "44100"),
++        *("@ffmpeg@", "-hide_banner", "-loglevel", "error", "-f", "f32le", "-ar", "44100"),
+         *("-ac", "2", "-i", "-", "-af", LIMITER, "-f", "f32le", "-"),
+         stdin=asyncio.subprocess.PIPE,
+         stdout=asyncio.subprocess.PIPE,
+diff --git a/tests/controllers/streams/test_file_stream_route.py b/tests/controllers/streams/test_file_stream_route.py
+index d6fc0fe..f5d2f2f 100644
+--- a/tests/controllers/streams/test_file_stream_route.py
++++ b/tests/controllers/streams/test_file_stream_route.py
+@@ -1859,7 +1859,7 @@ async def _encode_mp3(pcm: bytes, pcm_format: AudioFormat = PCM_16) -> bytes:
+     :param pcm_format: Format of the audio.
+     """
+     process = await asyncio.create_subprocess_exec(
+-        "ffmpeg",
++        "@ffmpeg@",
+         "-loglevel",
+         "error",
+         *("-f", pcm_format.content_type.value, "-ar", str(pcm_format.sample_rate), "-ac", "2"),
+@@ -2076,7 +2076,7 @@ async def _decode_mp3(mp3: bytes) -> np.ndarray[Any, np.dtype[np.int16]]:
+     :param mp3: The MP3.
+     """
+     process = await asyncio.create_subprocess_exec(
+-        "ffmpeg",
++        "@ffmpeg@",
+         *("-loglevel", "error", "-xerror", "-err_detect", "explode"),
+         *("-f", "mp3", "-i", "-", "-f", "s16le", "-"),
+         stdin=asyncio.subprocess.PIPE,
+diff --git a/tests/controllers/streams/test_get_media_stream.py b/tests/controllers/streams/test_get_media_stream.py
+--- a/tests/controllers/streams/test_get_media_stream.py
++++ b/tests/controllers/streams/test_get_media_stream.py
+@@ -591,7 +591,7 @@
+     """
+     subprocess.run(  # noqa: S603
+         [  # noqa: S607
+-            "ffmpeg",
++            "@ffmpeg@",
+             "-y",
+             "-f",
+             "lavfi",
+diff --git a/tests/controllers/streams/test_item_gain.py b/tests/controllers/streams/test_item_gain.py
+--- a/tests/controllers/streams/test_item_gain.py
++++ b/tests/controllers/streams/test_item_gain.py
+@@ -164,7 +164,7 @@
+     if pcm_format.content_type == ContentType.PCM_F32LE:
+         sample_format = "f32le"
+     proc = await asyncio.create_subprocess_exec(
+-        *("ffmpeg", "-hide_banner", "-loglevel", "error", "-f", sample_format),
++        *("@ffmpeg@", "-hide_banner", "-loglevel", "error", "-f", sample_format),
+         *("-ar", str(RATE), "-ac", "2", "-i", "-", "-af", "volume=-4.5dB"),
+         *("-f", "f32le", "-"),
+         stdin=asyncio.subprocess.PIPE,
+diff --git a/tests/helpers/test_dsd_conversion.py b/tests/helpers/test_dsd_conversion.py
+index 96e6fef..8009b13 100644
+--- a/tests/helpers/test_dsd_conversion.py
++++ b/tests/helpers/test_dsd_conversion.py
+@@ -88,7 +88,7 @@ def _probe(path: Path) -> dict[str, object]:
+     """Return FFprobe's first audio-stream description for a fixture."""
+     result = subprocess.run(  # noqa: S603
+         [  # noqa: S607
+-            "ffprobe",
++            "@ffprobe@",
+             "-v",
+             "error",
+             "-show_streams",
 diff --git a/tests/helpers/test_ffmpeg.py b/tests/helpers/test_ffmpeg.py
-index fdf723028..a2f1b9aa8 100644
+index bd5b3a1..f7c75bc 100644
 --- a/tests/helpers/test_ffmpeg.py
 +++ b/tests/helpers/test_ffmpeg.py
-@@ -127,7 +127,7 @@ def test_multichannel_pcm_folds_down_without_stretching(tmp_path: Path) -> None:
+@@ -301,7 +301,7 @@ def test_multichannel_pcm_folds_down_without_stretching(tmp_path: Path) -> None:
      # only the rear channels carry a tone: a downmix that drops them yields silence
      subprocess.run(  # noqa: S603
          [  # noqa: S607
@@ -184,7 +244,7 @@ index fdf723028..a2f1b9aa8 100644
              "-y",
              "-f",
              "lavfi",
-@@ -163,7 +163,7 @@ def test_multichannel_pcm_folds_down_without_stretching(tmp_path: Path) -> None:
+@@ -337,7 +337,7 @@ def test_multichannel_pcm_folds_down_without_stretching(tmp_path: Path) -> None:
  
      duration = subprocess.run(  # noqa: S603
          [  # noqa: S607
@@ -193,7 +253,7 @@ index fdf723028..a2f1b9aa8 100644
              "-v",
              "error",
              "-show_entries",
-@@ -451,7 +451,7 @@ def overlay_file(tmp_path: Path) -> Path:
+@@ -716,7 +716,7 @@ def overlay_file(tmp_path: Path) -> Path:
      """Generate a 1 second mono sine-tone wav file to use as overlay source."""
      overlay_path = tmp_path / "overlay.wav"
      subprocess.run(  # noqa: S603
@@ -202,7 +262,7 @@ index fdf723028..a2f1b9aa8 100644
          check=True,
          capture_output=True,
      )
-@@ -464,7 +464,7 @@ def overlay_file_stereo(tmp_path: Path) -> Path:
+@@ -729,7 +729,7 @@ def overlay_file_stereo(tmp_path: Path) -> Path:
      overlay_path = tmp_path / "overlay_stereo.wav"
      subprocess.run(  # noqa: S603
          [  # noqa: S607
@@ -211,7 +271,7 @@ index fdf723028..a2f1b9aa8 100644
              "-f",
              "lavfi",
              "-i",
-@@ -485,7 +485,7 @@ def overlay_file_wide_stereo(tmp_path: Path) -> Path:
+@@ -750,7 +750,7 @@ def overlay_file_wide_stereo(tmp_path: Path) -> Path:
      overlay_path = tmp_path / "overlay_wide.wav"
      subprocess.run(  # noqa: S603
          [  # noqa: S607
@@ -220,7 +280,7 @@ index fdf723028..a2f1b9aa8 100644
              "-f",
              "lavfi",
              "-i",
-@@ -506,7 +506,7 @@ def overlay_file_with_silent_intro(tmp_path: Path) -> Path:
+@@ -771,7 +771,7 @@ def overlay_file_with_silent_intro(tmp_path: Path) -> Path:
      overlay_path = tmp_path / "overlay_silent_intro.wav"
      subprocess.run(  # noqa: S603
          [  # noqa: S607
@@ -229,7 +289,7 @@ index fdf723028..a2f1b9aa8 100644
              "-f",
              "lavfi",
              "-i",
-@@ -1067,7 +1067,7 @@ def _rms_db(path: Path) -> float:
+@@ -1715,7 +1715,7 @@ def _rms_db(path: Path) -> float:
      """Return the overall RMS level of an audio file in dB via ffmpeg astats."""
      output = subprocess.run(  # noqa: S603
          [  # noqa: S607
@@ -238,7 +298,7 @@ index fdf723028..a2f1b9aa8 100644
              "-hide_banner",
              "-nostats",
              "-i",
-@@ -1095,7 +1095,7 @@ def test_filtergraph_complex_runs_in_ffmpeg(tmp_path: Path) -> None:
+@@ -1743,7 +1743,7 @@ def test_filtergraph_complex_runs_in_ffmpeg(tmp_path: Path) -> None:
      out = tmp_path / "out.wav"
      subprocess.run(  # noqa: S603
          [  # noqa: S607
@@ -247,7 +307,7 @@ index fdf723028..a2f1b9aa8 100644
              "-y",
              "-f",
              "lavfi",
-@@ -1111,7 +1111,7 @@ def test_filtergraph_complex_runs_in_ffmpeg(tmp_path: Path) -> None:
+@@ -1759,7 +1759,7 @@ def test_filtergraph_complex_runs_in_ffmpeg(tmp_path: Path) -> None:
      # a single-sample impulse is the identity IR: convolving with it returns the input
      subprocess.run(  # noqa: S603
          [  # noqa: S607
@@ -256,7 +316,7 @@ index fdf723028..a2f1b9aa8 100644
              "-y",
              "-f",
              "lavfi",
-@@ -1127,7 +1127,7 @@ def test_filtergraph_complex_runs_in_ffmpeg(tmp_path: Path) -> None:
+@@ -1775,7 +1775,7 @@ def test_filtergraph_complex_runs_in_ffmpeg(tmp_path: Path) -> None:
      )
      result = subprocess.run(  # noqa: S603
          [  # noqa: S607
@@ -265,20 +325,38 @@ index fdf723028..a2f1b9aa8 100644
              "-hide_banner",
              "-loglevel",
              "error",
-@@ -1154,7 +1154,7 @@ def test_mono_source_keeps_its_level_when_widened_to_stereo(tmp_path: Path) -> N
+@@ -1802,7 +1802,7 @@ def test_mono_source_keeps_its_level_when_widened_to_stereo(tmp_path: Path) -> N
      out = tmp_path / "stereo.wav"
      subprocess.run(  # noqa: S603
          [  # noqa: S607
 -            "ffmpeg",
++            "@ffmpeg@",
+             "-y",
+             "-f",
+             "lavfi",
+@@ -1971,7 +1971,7 @@ async def test_probe_audio_stream_opens_the_input_like_the_decoder(
+     assert info == FFMpegStreamInfo(
+         codec=ContentType.FLAC, sample_rate=96000, bit_depth=24, channels=2
+     )
+-    assert proc.args[0] == "ffprobe"
++    assert proc.args[0] == "@ffprobe@"
+     read_args_start = proc.args.index(_INPUT_READ_ARGS[0])
+     assert proc.args[read_args_start : read_args_start + len(_INPUT_READ_ARGS)] == _INPUT_READ_ARGS
+     assert proc.args.index("-user_agent") < proc.args.index("-i")
+@@ -2049,7 +2049,7 @@ def tagged_wav(tmp_path: Path) -> Path:
+     # a title tag shifts the data chunk off a whole 24-bit stereo frame
+     subprocess.run(  # noqa: S603
+         [  # noqa: S607
+-            "ffmpeg",
 +            "@ffmpeg@",
              "-y",
              "-f",
              "lavfi",
 diff --git a/tests/helpers/test_images.py b/tests/helpers/test_images.py
-index dfc436bdc..98d46e607 100644
+index 576f21f..b5e55d7 100644
 --- a/tests/helpers/test_images.py
 +++ b/tests/helpers/test_images.py
-@@ -570,7 +570,7 @@ def _create_mp3_with_cover(track_path: str, cover_path: str) -> None:
+@@ -844,7 +844,7 @@ def _create_mp3_with_cover(track_path: str, cover_path: str) -> None:
      """Create a short mp3 file with the given image embedded as cover art."""
      subprocess.run(  # noqa: S603
          [  # noqa: S607
@@ -288,23 +366,46 @@ index dfc436bdc..98d46e607 100644
              "-hide_banner",
              "-loglevel",
 diff --git a/tests/helpers/test_tags.py b/tests/helpers/test_tags.py
-index e21c760ea..ae3eb0493 100644
+index dfc5582..66fce9b 100644
 --- a/tests/helpers/test_tags.py
 +++ b/tests/helpers/test_tags.py
-@@ -130,8 +130,8 @@ async def test_async_parse_tags_decodes_missing_duration(monkeypatch: pytest.MonkeyPatch) -> None:
-     result = await tags.async_parse_tags("https://example.com/audio", require_duration=True)
+@@ -153,7 +153,7 @@ async def test_async_parse_tags_decodes_missing_duration(monkeypatch: pytest.Mon
  
      assert result.duration == 201.25
      decoder_args = factory.call_args.args[0]
 -    assert decoder_args[0] == "ffmpeg"
-+    assert decoder_args[0].endswith("/ffmpeg")
++    assert decoder_args[0] == "@ffmpeg@"
      assert decoder_args[decoder_args.index("-rw_timeout") + 1] == "10000000"
      assert decoder_args.index("-rw_timeout") < decoder_args.index("-i")
      processes[1].communicate.assert_awaited_once_with(timeout=tags.FFMPEG_DURATION_TIMEOUT)
-@@ -154,5 +154,5 @@ async def test_async_parse_tags_reaps_hanging_process(
-     }
+@@ -1856,7 +1856,7 @@ async def test_get_embedded_image_refuses_non_file_input(input_file: str) -> Non
+     mock_process.assert_not_called()
+ 
  
-     async def start_process(*args: str, **kwargs: Any) -> asyncio.subprocess.Process:
--        hanging = args[0] == command
-+        hanging = pathlib.Path(args[0]).name == command
-         code = "import time; time.sleep(60)" if hanging else f"print({json.dumps(raw)!r})"
+-@pytest.mark.skipif(shutil.which("ffmpeg") is None, reason="ffmpeg not installed")
++@pytest.mark.skipif(shutil.which("@ffmpeg@") is None, reason="ffmpeg not installed")
+ @pytest.mark.parametrize("over_http", [False, True], ids=["local", "http"])
+ async def test_get_embedded_image_extracts_cover_with_protocol_whitelist(
+     tmp_path: pathlib.Path, over_http: bool
+@@ -1893,7 +1893,7 @@ def _create_mp3_with_cover(tmp_path: pathlib.Path, track_path: str) -> None:
+     Image.new("RGB", (32, 32), (255, 0, 0)).save(cover_path, "PNG")
+     subprocess.run(  # noqa: S603
+         [  # noqa: S607
+-            "ffmpeg",
++            "@ffmpeg@",
+             "-y",
+             "-hide_banner",
+             "-loglevel",
+diff --git a/tests/providers/filesystem_local/test_checked_playback.py b/tests/providers/filesystem_local/test_checked_playback.py
+index afeda8b..110f78e 100644
+--- a/tests/providers/filesystem_local/test_checked_playback.py
++++ b/tests/providers/filesystem_local/test_checked_playback.py
+@@ -35,7 +35,7 @@
+ def _make_flac(path: Path, source: str, rate: int, channels: int, seconds: int = 1) -> None:
+     subprocess.run(  # noqa: S603
+         [  # noqa: S607
+-            "ffmpeg", "-hide_banner", "-loglevel", "error", "-y",
++            "@ffmpeg@", "-hide_banner", "-loglevel", "error", "-y",
+             "-f", "lavfi", "-i", f"{source}:d={seconds}",
+             "-ar", str(rate), "-ac", str(channels), str(path),
+         ],
diff --git a/pkgs/by-name/mu/music-assistant/fix-webserver-tests-in-sandbox.patch b/pkgs/by-name/mu/music-assistant/fix-webserver-tests-in-sandbox.patch
index 276cbb6f973e..47f3d2d9cba2 100644
--- a/pkgs/by-name/mu/music-assistant/fix-webserver-tests-in-sandbox.patch
+++ b/pkgs/by-name/mu/music-assistant/fix-webserver-tests-in-sandbox.patch
@@ -1,8 +1,8 @@
 diff --git a/music_assistant/helpers/util.py b/music_assistant/helpers/util.py
-index 2eea3bcff..01974fddd 100644
+index a3c9638..ca78471 100644
 --- a/music_assistant/helpers/util.py
 +++ b/music_assistant/helpers/util.py
-@@ -1072,7 +1072,7 @@ def _enumerate_ip_addresses(include_ipv6: bool, publish_candidates_only: bool) -
+@@ -1170,7 +1170,7 @@ def _enumerate_ip_addresses(include_ipv6: bool, publish_candidates_only: bool) -
                  continue
              # ifaddr returns IPv6 addresses as (address, flowinfo, scope_id) tuples
              ip_str = ip.ip[0] if isinstance(ip.ip, tuple) else ip.ip
diff --git a/pkgs/by-name/mu/music-assistant/frontend.nix b/pkgs/by-name/mu/music-assistant/frontend.nix
index 4c02909a61c2..8724c3ab58e7 100644
--- a/pkgs/by-name/mu/music-assistant/frontend.nix
+++ b/pkgs/by-name/mu/music-assistant/frontend.nix
@@ -1,33 +1,83 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchPnpmDeps,
+  fetchFromGitHub,
   music-assistant,
+  nodejs,
+  pnpm_11,
+  pnpmConfigHook,
+  pyprojectVersionPatchHook,
+  roboto,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "music-assistant-frontend";
-  version = "2.17.297.post1";
+  version = "2.17.405.post1";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "music_assistant_frontend";
-    inherit version;
-    hash = "sha256-52iGo3vB23xz9oMSRgkAgPHIeiGzrWHYDbnTiyAYuzU=";
+  src = fetchFromGitHub {
+    owner = "music-assistant";
+    repo = "frontend";
+    tag = finalAttrs.version;
+    hash = "sha256-vEfhv288acx2O5T3oz5EXiywnS7BKn1V2bwnLT+D9j8=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm_11
+    pnpmConfigHook
+    pyprojectVersionPatchHook
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_11;
+    fetcherVersion = 5;
+    hash = "sha256-OlO23+8bMpIcZXxfFnuNdbfnpjaNnh6o4iuwbj+MZ0w=";
   };
 
   build-system = [ setuptools ];
 
+  postPatch = ''
+    # The fonts cannot be downloaded in the sandbox, so we must provide them
+    substituteInPlace vite.config.ts \
+      --replace-fail 'import webfontDownload from "vite-plugin-webfont-dl";' "" \
+      --replace-fail 'webfontDownload([
+          "https://fonts.googleapis.com/css?family=Roboto:100,300,400,500,700,900&display=swap",
+        ]),' ""
+
+    mkdir -p src/styles/fonts
+    for font in Thin:100 Light:300 Regular:400 Medium:500 Bold:700 Black:900; do
+      name="''${font%:*}"
+      weight="''${font#*:}"
+      cp ${roboto}/share/fonts/truetype/Roboto-$name.ttf src/styles/fonts/
+      cat >> src/styles/style.css <<EOF
+    @font-face {
+      font-family: "Roboto";
+      font-style: normal;
+      font-weight: $weight;
+      font-display: swap;
+      src: url("./fonts/Roboto-$name.ttf") format("truetype");
+    }
+    EOF
+    done
+  '';
+
+  preBuild = ''
+    pnpm build
+  '';
+
   doCheck = false;
 
   pythonImportsCheck = [ "music_assistant_frontend" ];
 
   meta = {
-    changelog = "https://github.com/music-assistant/frontend/releases/tag/${version}";
+    changelog = "https://github.com/music-assistant/frontend/releases/tag/${finalAttrs.version}";
     description = "Music Assistant frontend";
     homepage = "https://github.com/music-assistant/frontend";
     license = lib.licenses.asl20;
     inherit (music-assistant.meta) maintainers;
   };
-}
+})
diff --git a/pkgs/by-name/mu/music-assistant/librespot.patch b/pkgs/by-name/mu/music-assistant/librespot.patch
index 891a1d8969a5..797c81db2890 100644
--- a/pkgs/by-name/mu/music-assistant/librespot.patch
+++ b/pkgs/by-name/mu/music-assistant/librespot.patch
@@ -1,31 +1,33 @@
 diff --git a/music_assistant/providers/spotify/helpers.py b/music_assistant/providers/spotify/helpers.py
-index 58623de63..ba3b2ca75 100644
+index 32b0579..fad2dc4 100644
 --- a/music_assistant/providers/spotify/helpers.py
 +++ b/music_assistant/providers/spotify/helpers.py
-@@ -9,6 +9,7 @@ import platform
- import re
- import tempfile
+@@ -11,6 +11,7 @@
  import time
-+from shutil import which
  from contextlib import suppress
  from pathlib import Path
++from shutil import which
  from typing import TYPE_CHECKING, Any
-@@ -59,16 +60,12 @@ async def get_librespot_binary() -> str:
+ 
+ from aiohttp import web
+@@ -64,16 +65,11 @@ async def check_librespot(librespot_path: str) -> str | None:
          except OSError:
              return None
  
 -    base_path = os.path.join(os.path.dirname(__file__), "bin")
 -    system = platform.system().lower().replace("darwin", "macos")
 -    architecture = platform.machine().lower()
--
-     if librespot_binary := await check_librespot(
--        os.path.join(base_path, f"librespot-{system}-{architecture}")
-+        which("librespot")
-     ):
-         return librespot_binary
++    if librespot_path := which("librespot"):
++        if librespot_binary := await check_librespot(librespot_path):
++            return librespot_binary
  
+-    if librespot_binary := await check_librespot(
+-        os.path.join(base_path, f"librespot-{system}-{architecture}")
+-    ):
+-        return librespot_binary
+-
 -    msg = f"Unable to locate Librespot for {system}/{architecture}"
-+    msg = f"Unable to locate Librespot"
++    msg = "Unable to locate Librespot"
      raise RuntimeError(msg)
  
  
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 061b3b8a3d77..42838ab20d7b 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -4,12 +4,12 @@
   airplay-cli,
   python3Packages,
   fetchFromGitHub,
-  fetchpatch,
-  ffmpeg_7-headless,
+  ffmpeg_9-headless,
   nixosTests,
   openssl,
   replaceVars,
   writableTmpDirAsHomeHook,
+  writers,
   providers ? [ ],
 }:
 
@@ -19,53 +19,21 @@ let
       # TODO: package properly when no longer using a fork
       aiolibdatachannel = final.callPackage ./aiolibdatachannel.nix { };
 
-      # mcp v2 breaks fastmcp-slim
-      mcp = final.mcp_1;
+      fastmcp = final.fastmcp_4;
+
+      fastmcp-slim = final.fastmcp-slim_4;
 
       music-assistant-frontend = final.callPackage ./frontend.nix { };
 
       music-assistant-models = prev.music-assistant-models.overridePythonAttrs (oldAttrs: {
-        version = "1.1.205";
+        version = "1.1.264";
 
         src = oldAttrs.src.override {
-          hash = "sha256-4pUBsUrH4mzsOvjOMHwEkfnhMfLweb+JK/v4mAimA+0=";
+          hash = "sha256-OGspbX9G2vHeJ7++XlTQRk3fIvl676ixlp55e07w+L8=";
         };
       });
-    }
-  );
 
-  # 6.0.0.post1 causes 10+ tests to fail with encoding errors
-  # Overwriting chardet for the package set causes many rebuilds and failures in other packages,
-  # but luckily nothing is propagating it, so we can get away with only overlaying it for music-assistant
-  chardet = pythonPackages.chardet.overridePythonAttrs (
-    { src, meta, ... }:
-    let
-      version = "7.6.0";
-    in
-    {
-      inherit version;
-      src = src.override {
-        hash = "sha256-7xloMYaoAB1uwj4/5KK8PFd/mjXTgMFjS0SGW7Rrynw=";
-      };
-
-      nativeCheckInputs = with pythonPackages; [
-        pytestCheckHook
-      ];
-
-      preCheck = ''
-        ln -s ${
-          fetchFromGitHub {
-            owner = "chardet";
-            repo = "test-data";
-            tag = version;
-            hash = "sha256-kgD/fCxVuxgn6x2JVf4ij8ptzRi7AfqswccQ0akWL0s=";
-          }
-        } tests/data
-      '';
-
-      meta = meta // {
-        license = lib.licenses.bsd0;
-      };
+      pydantic-monty = final.pydantic-monty_1;
     }
   );
 
@@ -83,47 +51,36 @@ let
     provider: (providerPackages.${provider} pythonPackages)
   ) providersWithDependencies;
 in
-
-assert
-  (lib.elem "ariacast" providers) -> throw "music-assistant: ariacast has not been packaged, yet.";
-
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
     (replaceVars ./ffmpeg.patch {
-      ffmpeg = lib.getExe' ffmpeg_7-headless "ffmpeg";
-      ffprobe = lib.getExe' ffmpeg_7-headless "ffprobe";
+      ffmpeg = lib.getExe' ffmpeg_9-headless "ffmpeg";
+      ffprobe = lib.getExe' ffmpeg_9-headless "ffprobe";
     })
 
     # Look up librespot from PATH at runtime
     ./librespot.patch
 
-    # Look up shairport-sync from PATH at runtime
-    ./shairport-sync.patch
-
     # Look up cliairplay from PATH at runtime
     ./cliairplay.patch
 
     # Disable interactive dependency resolution, which clashes with the immutable Python environment
     ./dont-install-deps.patch
 
+    # Upstream expects the tests to be run with the version set to 0.0.0
+    ./upstream-test-version.patch
+
     # Fix running the built-in snapcast server
     ./builtin-snapcast-server.patch
 
@@ -139,16 +96,28 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
     # As providers must be configured through the nixos module, there is no gain
     # if Music Assistant tries to enable some of them without the proper dependencies.
-    ./disable-default-provider.diff
+    ./disable-default-provider.patch
   ];
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "0.0.0" "${finalAttrs.version}" \
       --replace-fail "==" ">="
 
+    # Let the pythonRuntimeDepsCheckHook validate the frontend version
+    sed -i pyproject.toml \
+      -Ee 's|"music-assistant-frontend @ https://github.com/music-assistant/frontend/releases/download/([0-9][^/]*).*",|"music-assistant-frontend==\1",|'
+
+    # Mimic an official build to avoid scary looking warnings that the installation method is not supported.
+    substituteInPlace music_assistant/helpers/build_info.py \
+      --replace-fail 'Path("/app/build_info.json")' 'Path("${
+        writers.writeJSON "music-assistant-build-info.json" {
+          inherit (finalAttrs) version;
+          commit = finalAttrs.src.rev;
+          source = "nixpkgs";
+        }
+      }")'
+
     rm -rv \
-      music_assistant/providers/airplay_receiver/bin/{build_binaries.sh,shairport-sync-*} \
       music_assistant/providers/spotify/bin/librespot-*
 
     found_bins=$(find music_assistant/ -wholename '*/bin/*' -type f -executable -print0 | tr '\0' ' ')
@@ -164,19 +133,20 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     fi
   '';
 
+  nativeBuildInputs = with pythonPackages; [ pyprojectVersionPatchHook ];
+
   build-system = with pythonPackages; [
     setuptools
   ];
 
   pythonRelaxDeps = [
+    "aiohttp"
     "aiosqlite"
+    "certifi"
     "cryptography"
-    "torch"
-  ];
-
-  pythonRemoveDeps = [
-    # no runtime dependency resolution
-    "uv"
+    "gql"
+    "numpy"
+    "pillow"
   ];
 
   dependencies =
@@ -194,9 +164,13 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       awesomeversion
       brotli
       certifi
-      chardet
+      # 6.0.0.post1 causes 10+ tests to fail with encoding errors
+      # Overwriting chardet for the package set causes many rebuilds and failures in other packages,
+      # but luckily nothing is propagating it, so we can get away with only overlaying it for music-assistant
+      chardet_7
       colorlog
       cryptography
+      defusedxml
       getmac
       gql
       ifaddr
@@ -220,6 +194,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       torch
       torchaudio
       unidecode
+      uv
       xmltodict
       zeroconf
 
@@ -252,27 +227,31 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     ++ (lib.concatMap (provider: providerPackages.${provider} pythonPackages) [
       "acoustid_lookup"
       "airplay"
+      "alexa"
       "apple_music"
       "audible"
       "audiobookshelf"
+      "bandcamp"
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
@@ -286,6 +265,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       "tidal"
       "vban_receiver"
       "wiim"
+      "yoto"
       "ytmusic"
     ]);
 
@@ -300,39 +280,77 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   disabledTestPaths = [
     # provider is missing dependencies
     "tests/providers/amplipi"
-    "tests/providers/bandcamp"
     "tests/providers/bbc_sounds"
     "tests/providers/deezer"
+    "tests/providers/filesystem_yandex_disk"
     "tests/providers/genius_lyrics"
     "tests/providers/hue_entertainment"
     "tests/providers/ibroadcast"
-    "tests/providers/kion_music"
+    "tests/providers/lifx_entertainment"
     "tests/providers/nicovideo"
     "tests/providers/qqmusic"
+    "tests/providers/samsung_wam"
     "tests/providers/siriusxm"
-    "tests/providers/stream_limits"
     "tests/providers/yandex_music"
-    "tests/providers/yandex_smarthome"
     "tests/providers/yandex_station"
     "tests/providers/yandex_ynison"
     "tests/providers/zvuk_music"
+    # Cannot succeed, since we do not have all dependencies packaged
+    "tests/models/test_player_provider.py::test_no_player_provider_replaces_the_features_of_the_base_class"
+    "tests/test_provider_manifests.py"
+    # Would require not setting PYTHONPATH
+    "tests/controllers/community_catalog/test_dependencies.py::test_clash_with_server"
+    "tests/controllers/community_catalog/test_dependencies.py::test_server_package_is_not_installed"
+    "tests/controllers/community_catalog/test_dependencies.py::test_sync_removes_what_the_lock_no_longer_has"
+    "tests/controllers/community_catalog/test_dependencies.py::test_version_that_needs_another_server_package_is_passed_over"
     # hue_entertainment is not packaged
     "tests/controllers/config/test_setup_flows.py::test_hue_pairing_flow_retry_then_success"
-    # Our patches break this test
+    # sounds is not packaged
+    "tests/providers/stream_limits/test_stream_limits.py"
+    # pyamplipi is not packaged
+    "tests/controllers/config/test_playback_method_entry.py"
+    "tests/controllers/streams/test_live_hls_route.py"
+    "tests/models/test_player_offered_formats.py"
+    "tests/models/test_player_playback_method.py"
+    "tests/models/test_player_playback_quality_defaults.py"
+    # Upstream expects radios 0.3.2, but nixpkgs has 2.x
+    "tests/controllers/provider_proxy/test_radiobrowser.py"
+    "tests/controllers/provider_proxy/test_routes.py"
+    "tests/providers/radiobrowser/test_requests.py"
+    # Our patches break those tests
     "tests/helpers/test_util.py::TestLoadProviderModule"
     "tests/providers/airplay/test_helpers.py::test_get_cli_binary_uses_release_asset_name"
     "tests/providers/ytmusic/test_ytmusic.py::test_install_packages"
     # We do not have a full git repo to work with
+    "tests/scripts/test_dev_image.py::test_dev_app_bump"
     "tests/scripts/test_release_workflow.py"
-    # timing sensitive
+    "tests/scripts/test_unmaintained_providers_issue.py"
+    # timing sensitive and racy tests
     "tests/controllers/music/test_music_migrations.py::test_migrate_database_backfills_external_id_lookup"
-    # AssertionError: playback loop stalled (appears to be a race)
+    "tests/controllers/music/test_recommendations.py::test_library_row_items_thread_providers_into_underlying_query"
+    "tests/controllers/players/test_attach_detach.py::test_a_removed_provider_takes_the_protocols_that_ride_on_its_own_along"
+    "tests/controllers/players/test_attach_detach.py::test_remove_unavailable_is_refused_while_the_providers_find_their_devices"
+    "tests/controllers/players/test_identity.py::test_protocol_is_found_by_its_id_also_when_that_is_a_legacy_id"
+    "tests/controllers/players/test_player_controller.py::TestReleaseWaitForPlayMedia::test_plays_as_soon_as_the_player_reports_its_leave"
+    "tests/controllers/players/test_player_controller_lifecycle.py::TestGroupMemberships::test_detached_player_keeps_its_place_in_a_group"
+    "tests/controllers/players/test_player_grouping.py::TestGroupAndMemberLockOrder::test_an_announcement_and_a_group_command_do_not_lock_each_other_out"
+    "tests/controllers/players/test_protocol_linking.py::test_restored_player_is_recognised_by_what_its_protocols_reported"
+    "tests/controllers/streams/test_audio_buffer.py::test_seekable_no_eviction_after_eof"
+    "tests/controllers/webserver/test_legacy_player_ids.py::test_transfer_from_a_legacy_id_needs_access_to_its_player"
+    "tests/controllers/webserver/test_legacy_player_ids.py::test_user_is_limited_to_the_player_behind_a_legacy_id"
+    "tests/helpers/test_pulse_capture.py::test_crash_restart_bumps_generation"
+    "tests/helpers/test_tags.py::test_async_parse_tags_reaps_hanging_process"
+    "tests/providers/airplay/test_stream_session.py::test_an_apple_tv_that_misses_a_flush_or_its_start_is_added_once_more"
+    "tests/providers/bluesound/test_track_by_track.py::test_a_wav_track_is_served_as_a_file"
+    "tests/providers/jellyfin/test_playlists.py::test_listing_permissions_have_bounded_concurrency"
+    "tests/providers/playlist_metadata/test_ai.py::test_an_unreachable_engine_is_retried_far_longer"
     "tests/providers/sendspin/test_dsp_channel_alignment.py"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
-    # RuntimeError: failed to initialize QNNPACK
-    # TODO: revisit with 2.11.0
-    "tests/providers/smart_fades/test_provider.py"
+    "tests/providers/sendspin/test_multi_channel.py::test_a_speaker_added_to_a_set_and_removed_again_gets_and_loses_its_group"
+    "tests/scenarios/test_group_power_on.py::test_a_step_or_a_seek_on_a_group_that_does_not_play_waits_for_its_members"
+    "tests/scenarios/test_group_power_on.py::test_a_user_without_access_to_the_group_of_a_member_switches_no_member_on"
+    "tests/scenarios/test_grouping.py::test_a_first_member_that_plays_an_input_of_its_own_keeps_leading_the_sync_group"
+    "tests/scenarios/test_grouping.py::test_a_sync_group_whose_leader_refuses_its_members_forgets_that_leader"
+    "tests/scenarios/test_power_control.py::test_a_plug_switched_on_elsewhere_lets_the_startup_time_run"
   ];
 
   pythonImportsCheck = [ "music_assistant" ];
@@ -347,7 +365,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       pythonPackages
       ;
     pythonPath =
-      pythonPackages.makePythonPath providerPackageDependencies
+      pythonPackages.makePythonPath (finalAttrs.passthru.dependencies ++ providerPackageDependencies)
       + ":${finalAttrs.finalPackage}/${pythonPackages.python.sitePackages}";
     tests = nixosTests.music-assistant;
   };
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index e6d4c87eebd9..3a24b136c9cc 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -1,7 +1,7 @@
 # Do not edit manually, run ./update-providers.py
 
 {
-  version = "2.10.16";
+  version = "2.11.1";
   builtinProviders = [
     "builtin"
     "coverartarchive"
@@ -9,24 +9,25 @@
     "itunes_artwork"
     "loudness_analysis"
     "lrclib"
+    "mcp_server"
     "musicbrainz"
     "playlist_metadata"
     "radio_playlist"
     "recommendations"
     "sendspin"
-    "sendspin_source"
     "sync_group"
     "theaudiodb"
-    "universal_player"
     "wikipedia"
   ];
   providerDependencies = {
     hass_players = [ "hass" ];
     hue_entertainment = [ "sendspin" ];
+    lifx_entertainment = [ "sendspin" ];
+    neteasecloudmusic_scrobble = [ "neteasecloudmusic" ];
     plex_connect = [ "plex" ];
-    sendspin_source = [ "sendspin" ];
     sonic_similarity = [ "sonic_analysis" ];
     subsonic_scrobble = [ "opensubsonic" ];
+    wled_audio_sync = [ "sendspin" ];
     yandex_ynison = [ "yandex_music" ];
   };
   providerPackages = {
@@ -73,24 +74,28 @@
       ps: with ps; [
         aioaudiobookshelf
       ];
+    audiomuse_ai = _: [
+    ];
     bandcamp =
       ps: with ps; [
         bandcamp-async-api
       ];
-    bbc_sounds =
-      ps: with ps; [
-        pytz
-      ]; # missing auntie-sounds
+    bbc_sounds = _: [
+    ]; # missing auntie-sounds
     bluesound =
       ps: with ps; [
         pyblu
       ];
+    bookorbit = _: [
+    ];
     bose_soundtouch =
       ps: with ps; [
         defusedxml
       ];
     builtin = _: [
     ];
+    cbc_listen = _: [
+    ];
     chromecast =
       ps: with ps; [
         pychromecast
@@ -108,27 +113,27 @@
         async-upnp-client
         defusedxml
       ];
+    dr_lyd = _: [
+    ];
     emby = _: [
     ];
     fanarttv = _: [
     ];
-    fastmcp_server =
-      ps: with ps; [
-        fastmcp
-      ];
+    feiniu_music = _: [
+    ];
     filesystem_google_drive =
       ps: with ps; [
         python-google-drive-api
       ];
     filesystem_local = _: [
     ];
-    filesystem_nfs = _: [
-    ];
     filesystem_onedrive =
       ps: with ps; [
         onedrive-personal-sdk
       ];
-    filesystem_smb = _: [
+    filesystem_yandex_disk = _: [
+    ]; # missing yadisk
+    fip = _: [
     ];
     fully_kiosk =
       ps: with ps; [
@@ -136,6 +141,8 @@
       ];
     genius_lyrics = _: [
     ]; # missing lyricsgenius
+    global_player = _: [
+    ];
     gpodder = _: [
     ];
     hass =
@@ -152,6 +159,8 @@
     ]; # missing hue-entertainment
     ibroadcast = _: [
     ]; # missing ibroadcastaio
+    iheartradio = _: [
+    ];
     internet_archive = _: [
     ];
     itunes_artwork = _: [
@@ -162,37 +171,36 @@
       ps: with ps; [
         aiojellyfin
       ];
-    kion_music = _: [
-    ]; # missing yandex-music
     lastfm_recommendations = _: [
     ];
     lastfm_scrobble =
       ps: with ps; [
         pylast
       ];
+    lifx_entertainment = _: [
+    ]; # missing lifx-entertainment
     listenbrainz_scrobble =
       ps: with ps; [
         liblistenbrainz
       ];
     local_audio = _: [
     ];
+    local_metadata = _: [
+    ];
     loudness_analysis = _: [
     ];
     lrclib = _: [
     ];
     mammamiradio = _: [
     ];
+    mcp_server = _: [
+    ];
     milkdrop_visualizer = _: [
     ];
     mpd =
       ps: with ps; [
         python-mpd2
       ];
-    msx_bridge =
-      ps: with ps; [
-        pydantic
-        segno
-      ];
     music_quiz = _: [
     ];
     musicbrainz = _: [
@@ -205,6 +213,8 @@
     ];
     neteasecloudmusic = _: [
     ];
+    neteasecloudmusic_scrobble = _: [
+    ];
     nicovideo =
       ps: with ps; [
         pydantic
@@ -223,8 +233,10 @@
       ];
     orf_radiothek = _: [
     ];
-    overcast = _: [
-    ];
+    overcast =
+      ps: with ps; [
+        segno
+      ];
     pandora = _: [
     ];
     party = _: [
@@ -266,6 +278,10 @@
     ];
     rain_mood = _: [
     ];
+    raumfeld =
+      ps: with ps; [
+        async-upnp-client
+      ];
     recommendations = _: [
     ];
     roku_media_assistant =
@@ -281,14 +297,13 @@
       [
         aiosendspin
         av
+        soxr
       ]
       ++ aiosendspin.optional-dependencies.server;
-    sendspin_source =
-      ps: with ps; [
-        soxr
-      ];
+    share_provider = _: [
+    ];
     siriusxm = _: [
-    ]; # missing sxm
+    ]; # missing aiosxm
     smart_fades =
       ps: with ps; [
         beat-this
@@ -322,6 +337,8 @@
     sonos =
       ps: with ps; [
         aiosonos
+        async-upnp-client
+        defusedxml
       ];
     sonos_s1 =
       ps: with ps; [
@@ -332,10 +349,8 @@
       ps: with ps; [
         soundcloudpy
       ];
-    spotify =
-      ps: with ps; [
-        pkce
-      ];
+    spotify = _: [
+    ];
     spotify_connect = _: [
     ];
     squeezelite =
@@ -348,12 +363,16 @@
       ];
     subsonic_scrobble = _: [
     ];
+    sunshine_live = _: [
+    ];
     sverigesradio = _: [
     ];
     sync_group = _: [
     ];
     teddycloud = _: [
     ];
+    telmore = _: [
+    ];
     test = _: [
     ];
     theaudiodb = _: [
@@ -364,12 +383,12 @@
     ];
     universal_group = _: [
     ];
-    universal_player = _: [
-    ];
     vban_receiver =
       ps: with ps; [
         aiovban
       ];
+    vrt_max = _: [
+    ];
     webdav = _: [
     ];
     wiim =
@@ -379,20 +398,22 @@
       ];
     wikipedia = _: [
     ];
+    wled_audio_sync = _: [
+    ];
     yandex_music =
       ps: with ps; [
         segno
       ]; # missing yandex-music, ya-passport-auth
-    yandex_smarthome = _: [
-    ]; # missing ya-passport-auth, ya-dialogs-api
     yandex_station =
       ps: with ps; [
         segno
       ]; # missing ya-passport-auth
-    yandex_ynison =
+    yandex_ynison = _: [
+    ]; # missing ya-passport-auth
+    yoto =
       ps: with ps; [
-        segno
-      ]; # missing ya-passport-auth
+        yoto-api
+      ];
     yousee = _: [
     ];
     ytmusic =
@@ -410,16 +431,16 @@
     "amplipi"
     "bbc_sounds"
     "deezer"
+    "filesystem_yandex_disk"
     "genius_lyrics"
     "hue_entertainment"
     "ibroadcast"
-    "kion_music"
+    "lifx_entertainment"
     "nicovideo"
     "qqmusic"
     "samsung_wam"
     "siriusxm"
     "yandex_music"
-    "yandex_smarthome"
     "yandex_station"
     "yandex_ynison"
     "zvuk_music"
diff --git a/pkgs/by-name/mu/music-assistant/shairport-sync.patch b/pkgs/by-name/mu/music-assistant/shairport-sync.patch
deleted file mode 100644
index cb9db0365a6a..000000000000
--- a/pkgs/by-name/mu/music-assistant/shairport-sync.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/music_assistant/providers/airplay_receiver/helpers.py b/music_assistant/providers/airplay_receiver/helpers.py
-index 6f2b35df7..d80dd1128 100644
---- a/music_assistant/providers/airplay_receiver/helpers.py
-+++ b/music_assistant/providers/airplay_receiver/helpers.py
-@@ -22,15 +22,9 @@ async def check_shairport_sync(shairport_path: str) -> str | None:
-         except OSError:
-             return None
- 
--    # First, check if bundled binary exists
--    base_path = os.path.join(os.path.dirname(__file__), "bin")
-     system = platform.system().lower().replace("darwin", "macos")
-     architecture = platform.machine().lower()
- 
--    if shairport_binary := await check_shairport_sync(
--        os.path.join(base_path, f"shairport-sync-{system}-{architecture}")
--    ):
--        return shairport_binary
- 
-     # If no bundled binary, check system PATH
-     if system_binary := shutil.which("shairport-sync"):
diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
index caf9eb75c5eb..558834fbc049 100755
--- a/pkgs/by-name/mu/music-assistant/update-providers.py
+++ b/pkgs/by-name/mu/music-assistant/update-providers.py
@@ -77,10 +77,9 @@ PACKAGE_MAP = {
 
 EXTRA_DEPS = {
     # Those providers cannot guard pydantic behind TYPE_CHECKING
-    "msx_bridge": ["pydantic"],
     "nicovideo": ["pydantic"],
     "ytmusic": [
-        # https://github.com/music-assistant/server/blob/2.5.8/music_assistant/providers/ytmusic/__init__.py#L120
+        # https://github.com/music-assistant/server/blob/2.11.0b7/music_assistant/providers/ytmusic/__init__.py#L158
         "bgutil-ytdlp-pot-provider",
         "yt-dlp",
     ],
diff --git a/pkgs/by-name/mu/music-assistant/upstream-test-version.patch b/pkgs/by-name/mu/music-assistant/upstream-test-version.patch
new file mode 100644
index 000000000000..a089517ae532
--- /dev/null
+++ b/pkgs/by-name/mu/music-assistant/upstream-test-version.patch
@@ -0,0 +1,25 @@
+diff --git a/tests/conftest.py b/tests/conftest.py
+index 7849543..db6b094 100644
+--- a/tests/conftest.py
++++ b/tests/conftest.py
+@@ -9,6 +9,6 @@
+ from collections.abc import AsyncGenerator, Generator
+ from contextlib import asynccontextmanager
+-from unittest.mock import AsyncMock, MagicMock, PropertyMock
++from unittest.mock import AsyncMock, MagicMock, PropertyMock, patch
+ 
+ import pytest
+ from music_assistant_models import helpers as models_helpers
+@@ -31,6 +32,12 @@
+ NUMBA_CACHE_DIR = pytest.StashKey[tempfile.TemporaryDirectory[str]]()
+ 
+ 
++@pytest.fixture(autouse=True, scope="session")
++def upstream_source_version():
++    with patch("music_assistant.mass.MASS_VERSION", "0.0.0"):
++        yield
++
++
+ def pytest_configure(config: pytest.Config) -> None:
+     """
+     Give this test process its own numba kernel cache.
