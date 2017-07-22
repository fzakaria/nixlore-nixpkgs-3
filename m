From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrading spotify to 1.0.59 causes segfault
Date: Sat, 22 Jul 2017 09:07:15 +0000
Message-ID: <27560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27560
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I made what I assume is the trivial update, https://github.com/srhb/nixpkgs/commit/2a2755f775bf040a9754de4e2e54df259e82b1ff , since the previous Spotify .deb had been removed from the upstream location. Unfortunately, Spotify segfaults on launch without any very helpful errors. I can't figure out how to debug this.

### Steps to reproduce

With the above commit,

    ❯ $(nix-build . -A spotify)/bin/spotify
    /nix/store/3pcgx1021cppkjqhakaq9986wiybdhgv-spotify-1.0.59.395.ge6ca9946-18/bin/spotify: /nix/store/3pcgx1021cppkjqhakaq9986wiybdhgv-spotify-1.0.59.395.ge6ca9946-18/lib/spotify/libcrypto.so.1.0.0: no version information available (required by /nix/store/3pcgx1021cppkjqhakaq9986wiybdhgv-spotify-1.0.59.395.ge6ca9946-18/bin/spotify)
    /nix/store/3pcgx1021cppkjqhakaq9986wiybdhgv-spotify-1.0.59.395.ge6ca9946-18/bin/spotify: /nix/store/3pcgx1021cppkjqhakaq9986wiybdhgv-spotify-1.0.59.395.ge6ca9946-18/lib/spotify/libssl.so.1.0.0: no version information available (required by /nix/store/3pcgx1021cppkjqhakaq9986wiybdhgv-spotify-1.0.59.395.ge6ca9946-18/bin/spotify)
    /nix/store/3pcgx1021cppkjqhakaq9986wiybdhgv-spotify-1.0.59.395.ge6ca9946-18/bin/spotify: /nix/store/iysacqzg86913w2z7y45a67475q4x75x-curl-7.54.1/lib/libcurl.so.4: no version information available (required by /nix/store/3pcgx1021cppkjqhakaq9986wiybdhgv-spotify-1.0.59.395.ge6ca9946-18/bin/spotify)
    /nix/store/3pcgx1021cppkjqhakaq9986wiybdhgv-spotify-1.0.59.395.ge6ca9946-18/share/spotify/.spotify-wrapped: /nix/store/3pcgx1021cppkjqhakaq9986wiybdhgv-spotify-1.0.59.395.ge6ca9946-18/lib/spotify/libcrypto.so.1.0.0: no version information available (required by /nix/store/3pcgx1021cppkjqhakaq9986wiybdhgv-spotify-1.0.59.395.ge6ca9946-18/share/spotify/.spotify-wrapped)
    /nix/store/3pcgx1021cppkjqhakaq9986wiybdhgv-spotify-1.0.59.395.ge6ca9946-18/share/spotify/.spotify-wrapped: /nix/store/3pcgx1021cppkjqhakaq9986wiybdhgv-spotify-1.0.59.395.ge6ca9946-18/lib/spotify/libssl.so.1.0.0: no version information available (required by /nix/store/3pcgx1021cppkjqhakaq9986wiybdhgv-spotify-1.0.59.395.ge6ca9946-18/share/spotify/.spotify-wrapped)
    /nix/store/3pcgx1021cppkjqhakaq9986wiybdhgv-spotify-1.0.59.395.ge6ca9946-18/share/spotify/.spotify-wrapped: /nix/store/iysacqzg86913w2z7y45a67475q4x75x-curl-7.54.1/lib/libcurl.so.4: no version information available (required by /nix/store/3pcgx1021cppkjqhakaq9986wiybdhgv-spotify-1.0.59.395.ge6ca9946-18/share/spotify/.spotify-wrapped)
    /proc/self/exe: /nix/store/3pcgx1021cppkjqhakaq9986wiybdhgv-spotify-1.0.59.395.ge6ca9946-18/lib/spotify/libcrypto.so.1.0.0: no version information available (required by /proc/self/exe)
    /proc/self/exe: /nix/store/3pcgx1021cppkjqhakaq9986wiybdhgv-spotify-1.0.59.395.ge6ca9946-18/lib/spotify/libssl.so.1.0.0: no version information available (required by /proc/self/exe)
    /proc/self/exe: /nix/store/iysacqzg86913w2z7y45a67475q4x75x-curl-7.54.1/lib/libcurl.so.4: no version information available (required by /proc/self/exe)
    [0722/110415.960945:ERROR:child_thread_impl.cc(762)] Request for unknown Channel-associated interface: ui::mojom::GpuMain
    zsh: segmentation fault  $(nix-build . -A spotify)/bin/spotify

     ❯ nixos-version
     17.09.git.1e1472e (Hummingbird)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27560
