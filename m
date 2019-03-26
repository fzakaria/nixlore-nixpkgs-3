From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vlc: Add chromecast support
Date: Tue, 26 Mar 2019 14:00:39 +0000
Message-ID: <58365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58365
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current vlc derivation does not include chromecast support.

I believe we need to add the flags `--enable-sout --enable-chromecast` during the configuration step to enable it by default, which I think is a reasonable thing to do.

I tried to do the minimal change myself, but looks like we need some new dependencies that don't exist in nixpkg yet:

```diff
diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
index cd3999e38c0..777e302e8e5 100644
--- a/pkgs/applications/video/vlc/default.nix
+++ b/pkgs/applications/video/vlc/default.nix
@@ -76,6 +76,8 @@ stdenv.mkDerivation rec {
   # "--enable-foo" flags here
   configureFlags = [
     "--with-kde-solid=$out/share/apps/solid/actions"
+    "--enable-sout"
+    "--enable-chromecast"
   ] ++ optional onlyLibVLC "--disable-vlc";
```

```
$ nix-env -i vlc -f $PWD
...
checking for protoc... no
checking for protobuf-lite >= 2.5.0... no
configure: error: Library protobuf-lite >= 2.5.0 needed for chromecast was not found
builder for '/nix/store/n8ky60h4n2r67agrgag5m5znijk2df59-vlc-3.0.6.drv' failed with exit code 1
```

I'm still fairly new so it will take some learning to figure out what needs to be done to package protobuf-lite (not sure I'll get around to it anytime soon).

If anyone else is into making these changes, it would be much appreciated. Or please let me know if I'm off-track here and there's a better way to do this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58365
