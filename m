From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rclone-browser: init at 1.2
Date: Sun, 12 Aug 2018 23:48:25 +0000
Message-ID: <44589.rc209471834@nixpkgs.nixlore.dev>
In-Reply-To: <44589.rc208107830@nixpkgs.nixlore.dev>
References: <44589@nixpkgs.nixlore.dev> <44589.rc208107830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44589#discussion_r209471834
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rclone/browser.nix b/pkgs/applications/networking/sync/rclone/browser.nix
> @@ -0,0 +1,20 @@
> [...]
> +    sha256 = "1ldradd5c606mfkh46y4mhcvf9kbjhamw0gahksp9w43h5dh3ir7";
> +  };
> +  buildInputs = [ qt5.qtbase cmake ];
> +  meta = with stdenv.lib; {
> +    description = "Graphical Frontend to Rclone written in Qt";
> +    homepage = https://github.com/mmozeiko/RcloneBrowser;
> +    license = licenses.unlicense;
> +    platforms = platforms.all;

Fails on Darwin:

```
CMake Error at CMakeLists.txt:14 (find_package):
  By not providing "FindQt5MacExtras.cmake" in CMAKE_MODULE_PATH this project
  has asked CMake to find a package configuration file provided by
  "Qt5MacExtras", but CMake did not find one.

  Could not find a package configuration file provided by "Qt5MacExtras" with
  any of the following names:

    Qt5MacExtrasConfig.cmake
    qt5macextras-config.cmake

  Add the installation prefix of "Qt5MacExtras" to CMAKE_PREFIX_PATH or set
  "Qt5MacExtras_DIR" to a directory containing one of the above files.  If
  "Qt5MacExtras" provides a separate development package or SDK, be sure it
  has been installed.


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-rclone-browser-1.2.drv-0/source/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/bbcpjpzqhnnalljyafvb9zfbdzzxlj7q-rclone-browser-1.2.drv' failed with exit code 1
error: build of '/nix/store/bbcpjpzqhnnalljyafvb9zfbdzzxlj7q-rclone-browser-1.2.drv' failed
```
