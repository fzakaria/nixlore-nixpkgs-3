From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Improvements to the clementine package.
Date: Thu, 30 Apr 2015 01:11:45 +0000
Message-ID: <7640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7640
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-  Pass the gstreamer plugins as a list attribute instead of
  individual attributes.
  -  This should allow for greater customization (e.g.: a
      user can add / remove plugins by overriding
      the plugin list attribute).
  
  This is the same technique as used for wrapping chrome
  with gstreamer plugins.
-  Moved integration of gstreamer plugins, spotify
  library and clementine into a wrapper derivation.
  -  This should allow a user to change the gstreamer
      plugin set and activate / deactivate the spotify
      plugin without triggering a whole rebuild of the
      clementine sources (which is pretty long).
## Tests

Tested complex meta data with `nix-env -qa --xml --meta 'clementine-1.2.3'`.

Tested proper execution of the application and integration with gstreamer plugins.

Validated that changing gstreamer plugin set or spotify option effectively does
not trigger a recompile.

The spotify option no longer seem to be necessary as the clementine application
will automatically fetch the proper `libspotify` library with its plugin (`blob`) when
user install it from the setting page.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7640
base-commit: 2efbbaaa8645e8d0cfc9deb0fe808275a7ac7aa3
