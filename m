From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] default applications for xserver specified by mime types
Date: Sun, 25 Jan 2015 22:32:55 +0000
Message-ID: <5966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5966
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A much needed feature!

This works in enlightenment and should work in other window/desktop managers, I haven't touched any specific window/desktop manager settings.

When you set

```
services.xserver.defaultApps = [
    {mimetypes = ["text/plain" "text/css"]; exec = "${pkgs.sublime3}/bin/sublime";}
    {mimetypes = ["image/png" "image/jpeg" "image/gif" "image/x-apple-ios-png"]; exec = "${pkgs.e19.ephoto}/bin/ephoto";}
    {
        mimetypes = ["video/x-msvideo" "video/mp4" "application/mp4" "video/x-m4v" "video/x-ms-wmv"
            "video/x-matroska" "video/quicktime"];
        exec = "${pkgs.mpv}/bin/mpv --hwdec=vdpau --vo=vdpau --no-terminal --force-window";
    }
];
```

then for example: plain text files beside css files should be opened by sublime text editor.

Right mime types are tricky to find and different applications see for the same file differently, for example:
Mimetype `image/png` is supposed to match `png` files, but enlightenment_filemanager sees this as `image/x-apple-ios-png`.

And yes, I know that I am creating two the same files named differently: `defaults.list` and `mimeapps.list`, the first one should be deprecated but for example enlightenment file manager uses it (I strace'd it).

Suggestions and questions are more than welcome before merging.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5966
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
