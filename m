From: "nschoe" <nschoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gst-launch-1.0 needs glib-networking for SSL/TLS support
Date: Sat, 02 Nov 2019 13:08:37 +0000
Message-ID: <72579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72579
X-GitHub-Login: nschoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Gstreamer cannot support SSL/TLS URIs.

**To Reproduce**
Steps to reproduce the behavior:
1. Enter a `nix-shell` environment with the gstreamer plugins:
`nix-shell -p nix-shell -p gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good`
2. Try using a basic pipeline from gstreamer basic tutorial:
`gst-launch-1.0 playbin uri=https://www.freedesktop.org/software/gstreamer-sdk/data/media/sintel_trailer-480p.webm`

**Expected behavior**
It should open the video and play it.

**Error reported**
I get this error:
```
Setting pipeline to PAUSED ...
Pipeline is PREROLLING ...
Got context from element 'source': gst.soup.session=context, session=(SoupSession)NULL, force=(boolean)false;
ERROR: from element /GstPlayBin:playbin0/GstURIDecodeBin:uridecodebin0/GstSoupHTTPSrc:source: Secure connection setup failed.
Additional debug info:
../ext/soup/gstsouphttpsrc.c(1379): gst_soup_http_src_parse_status (): /GstPlayBin:playbin0/GstURIDecodeBin:uridecodebin0/GstSoupHTTPSrc:source:
TLS/SSL support not available; install glib-networking (6), URL: https://www.freedesktop.org/software/gstreamer-sdk/data/media/sintel_trailer-480p.webm, Redirect to: (NULL)
ERROR: pipeline doesn't want to preroll.
Setting pipeline to NULL ...
Freeing pipeline ...
```
**What I tried**

1. So I tried getting in a new shell with `glib-networking` and `gnutls` added, it doesn't change anything.
2. I asked around on #gstreamer (IRC), but all I got was "you need a gnutls enabled glib-networking". So I took a look at glib-networking/default.nix, it already has `gnutls` as a dependency. By looking at the meson options on the github for glib-networking, I saw that the feature `gnutls` was set to `auto`, so I added `-Dgnutls=enabled` in the `mesonFlags` array, in glib-networking/default.nix and tried entering the shell again, but I keep getting the same error.
3. Somebody on #nixos (IRC) told me about `wrapGAppsHook`, which I did not understand, but from a quick look at the nixos manual, I tried adding it to glib-networking's dependencies and added `wrapGAppsHook` in its `nativeBuildInputs` list but again, it did not make the slight difference.

So I don't understand what is going one nor what should be done.

Please note that I then tried to use the uninstalled version of gstreamer, build with `gst-build`. Everything builds okay and all, but I have _the same problem_. So I don't know what is wrong :/

For information, here is my shell.nix's `buildInputs` (for building and using the uninstalled `gst-build`):
```
buildInputs = [
                glib
                pkg-config
                flex
                cmake
                bison
                libsoup
                libnice
                gnutls
                openssl
                meson
                python35
                ninja
                openh264
                json-glib
                glib-networking
    ];
```
Not sure if this helps.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
- system: `"x86_64-linux"`
 - host os: `Linux 4.19.79, NixOS, 19.03.173592.e758436f986 (Koi)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(nschoe): `""`
 - channels(root): `"nixos-19.03.173592.e758436f986, unstable-20.03pre196725.94500c93dc2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
I don't know how much this is related, but I tried running centricular's gstreamer-based, webrtc example, it compiled okay, but when run, I get:
```
 ./webrtc-sendrecv --peer-id=2134
Connecting to server...
< HTTP/1.1 6 TLS/SSL support not available; install glib-networking
< Soup-Debug-Timestamp: 1572699994
< Soup-Debug: SoupMessage 0 (0x1add0c0)
  
The server did not accept the WebSocket handshake.

(webrtc-sendrecv:13589): GLib-CRITICAL **: 14:06:34.305: g_main_loop_unref: assertion 'loop != NULL' failed
```
So it seems to be that this is a problem with the networking part of the glib? Something like that?

Thanks for your time.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72579
