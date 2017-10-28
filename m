From: "castilma" <castilma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clementineFree segfaults
Date: Sat, 28 Oct 2017 14:06:47 +0000
Message-ID: <30894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30894
X-GitHub-Login: castilma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description



### Steps to reproduce
1. nix-env -iA nixos.clementineFree
2. try to play a vorbis/opus file. (no format works for me, but mp3 and the like probably don't work because of "Free" in the package name.)
result:
```
...
(clementine:7138): GStreamer-CRITICAL **: gst_object_unref: assertion 'object != NULL' failed
Segmentation fault
```

this is pretty similar to #10326.
after that i tried installing gstreamer packages. (even though this should only be necessary for additional plugins, right?)
```
$ nix-env -q |grep gst
gst-plugins-bad-1.10.4
gst-plugins-base-1.10.4
gst-plugins-good-1.10.4
gst-plugins-ugly-1.10.4
gstreamer-1.10.4
gstreamermm-1.8.0
qt-gstreamer-0.10.3
```
still the same result.


## Technical details

* System: 17.03.1931.8b8977f9ff (Gorilla)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "17.03.1931.8b8977f9ff"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30894
