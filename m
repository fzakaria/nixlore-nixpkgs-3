From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] New Fontconfig NixOS module, with fontconfig-ultimate
Date: Sun, 30 Nov 2014 20:13:53 +0000
Message-ID: <5194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5194
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requesting feedback before I push to staging. /cc @vcunat @lethalman who have expressed interest in the past.

Let me summarize the most controversial changes first:
- `fonts.enableFontConfig` becomes `fonts.fontconfig.enable` because all the other Fontconfig settings are going under `fonts.fontconfig`. Old configurations will still build, but a warning will be generated.
- `fontconfig-ultimate` (formerly Infinality) is enabled by default, with full hinting. It looks infinitely better than our old default rendering (slight hinting, Infinality disabled). Some people will not like how it looks, but it's easy to change.
- DejaVu replaces Bitstream Vera in the default install. DejaVu has better Unicode coverage and better hinting. It is used for the generic `monospace`, `sans-serif`, and `serif` faces.

Here is a comprehensive description of the options I added (from the commit messages):
- The option `fonts.enableFontConfig` has (finally) been renamed
  `fonts.fontconfig.enable`.
- Configurations are loaded in this order: first the Fontconfig-upstream
  configuration is loaded, then the NixOS-specific font directories are
  set, the system-wide default configuration is loaded, and finally the
  user configuration is loaded (if enabled).
- The NixOS options `fonts.fontconfig.defaultFonts.monospace`,
  `fonts.fontconfig.defaultFonts.sansSerif` and
  `fonts.fontconfig.defaultFonts.serif` are added to allow setting the
  default system-wide font used for these generic faces. The defaults
  are the appropriate faces from the DejaVu collection because of their
  comprehensive Unicode coverage, clean rendering, and excellent
  legibility.
- The NixOS option `fonts.fontconfig.antialias` can be used to disable
  antialiasing (it is enabled by default).
- The options `fonts.fontconfig.subpixel.rgba` and
  `fonts.fontconfig.subpixel.lcdfilter` control the system-wide default
  settings for subpixel order and LCD filtering algorithm,
  respectively.
- `fonts.fontconfig.hinting.enable` can be used to disable TrueType font
  hinting (it is enabled by default).
  `fonts.fontconfig.hinting.autohint` controls the FreeType autohinter.
  `fonts.fontconfig.hinting.style` controls the hint style; it is "full"
  by default.
- User configurations can be disabled system-wide by setting
  `fonts.fontconfig.includeUserConf = false`. They are enabled by
  default so users can set Fontconfig options in the desktop environment
  of their choice.
- The option `fonts.fontconfig.ultimate.enable` can be used to disable
  the fontconfig-ultimate configuration.
- The user-configurable options provided by fontconfig-ultimate are
  exposed in the NixOS module: `allowBitmaps` (default: true),
  `allowType1` (default: false), `useEmbeddedBitmaps` (default: false),
  `forceAutohint` (default: false), `renderMonoTTFAsBitmap` (default:
  false).
- Upstream provides three substitution modes for substituting TrueType
  fonts for Type 1 fonts (which do not render well). The default,
  "free", substitutes free fonts for Type 1 fonts. The option "ms"
  substitutions Microsoft fonts for Type 1 fonts. The option "combi"
  uses a combination of Microsoft and free fonts. Substitutions can also
  be disabled.
- All 21 of the Infinality rendering modes supported by fontconfig-ultimate
  or by the original Infinality distribution can be selected through
  `fonts.fontconfig.ultimate.rendering`. The default is the medium style
  provided by fontconfig-ultimate. Any of the modes may be customized,
  or Infinality rendering can be disabled entirely.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5194
base-commit: 43c4d78bc6e19476c122efc82316122722e988aa
