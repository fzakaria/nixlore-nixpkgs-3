From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hardware-accelerated Firefox crashes with SHADER COMPILATION FAILED
Date: Thu, 18 Oct 2018 19:39:02 +0000
Message-ID: <48679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48679
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
kevin@rem$ firefox                                                                                                                                ~
=== SHADER COMPILATION FAILED ===
=== Source:
#ifdef GL_ES
precision mediump float;
#define COLOR_PRECISION lowp
#define EDGE_PRECISION mediump
#else
#define COLOR_PRECISION
#define EDGE_PRECISION
#endif
varying vec2 vTexCoord;
uniform sampler2D uTexture;
vec4 sample(vec2 coord) {
  vec4 color;
  color = texture2D(uTexture, coord);
  color = color.bgra;
  color = vec4(color.rgb, 1.0);
  return color;
}
void main() {
  vec4 color = sample(vTexCoord);
  COLOR_PRECISION float mask = 1.0;
  color *= mask;
  gl_FragColor = color;
}


=== Log:
0:11(6): error: syntax error, unexpected SAMPLE, expecting ',' or ';'

============
[Child 24973, Chrome_ChildThread] WARNING: pipe error (27): Connection reset by peer: file /build/firefox-62.0.3/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 353
[Child 24973, Chrome_ChildThread] WARNING: pipe error (26): Connection reset by peer: file /build/firefox-62.0.3/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 353
[Child 24973, Chrome_ChildThread] WARNING: pipe error (19): Connection reset by peer: file /build/firefox-62.0.3/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 353
[Child 24973, Chrome_ChildThread] WARNING: pipe error (18): Connection reset by peer: file /build/firefox-62.0.3/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 353
[Child 24973, Chrome_ChildThread] WARNING: pipe error (17): Connection reset by peer: file /build/firefox-62.0.3/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 353
[1]    24837 segmentation fault  firefox
```

This happens every time I start Firefox in hardware-accelerated mode. Without acceleration, it runs fine (though slowly). I've also tried refreshing Firefox, enabling WebRender, and using Firefox Nightly, without any change.

### Steps to reproduce

1. Enable `layers.acceleration.force-enabled` in Firefox's `about:config`.
2. Restart Firefox.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.14-ck1, NixOS, 19.03.git.b2a3bb4 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48679
