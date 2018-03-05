From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vlc: 2.2.8 -> 3.0.2
Date: Mon, 05 Mar 2018 20:25:15 +0000
Message-ID: <35124.c370552830@nixpkgs.nixlore.dev>
In-Reply-To: <35124@nixpkgs.nixlore.dev>
References: <35124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35124#issuecomment-370552830
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two more notes from looking at this bit more:

1. On startup vlc would print a bunch of warnings about stale plugin cache entries:

    ```
    stale plugins cache: modified /nix/store/yzbyk4c8m3xsz39y47akpbn013lzxayy-vlc-3.0.1/lib/vlc/plugins/misc/libexport_plugin.so
    ```

    It seems that it's maintaining some sort of cache / database of those plugins and from a quick look the validity of the entries is based on the mtime of the file as well as its size. Since the cache looks to be generated in the install phase it's problematic as Nix will reset the mtimes and I guess the fixup phase may change the sizes too? (with stripping / shrinking etc.).
    I worked around it for now with an ugly hack:

    ```
    postFixup = ''
      find $out/lib/vlc/plugins -exec touch -d @1 '{}' ';'
      $out/lib/vlc/vlc-cache-gen $out/vlc/plugins
    '';
    ```
    which resets the mtimes to what they will be in the store, does so after the fixup phase and regenerates the cache. There is probably a better way to work around this but thought I would at least mention this.
2. `phonon-backend-vlc` fails to build with vlc 3 but an upstream update of that package is available and appears to fix the build failure.
