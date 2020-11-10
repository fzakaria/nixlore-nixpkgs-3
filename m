From: "mwilsoncoding" <mwilsoncoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: utsushi fails to scan with ES-60W
Date: Tue, 10 Nov 2020 19:21:25 +0000
Message-ID: <71070.c724913288@nixpkgs.nixlore.dev>
In-Reply-To: <71070@nixpkgs.nixlore.dev>
References: <71070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71070#issuecomment-724913288
X-GitHub-Login: mwilsoncoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's some additional context in [gitlab/utsushi/utsushi#98](https://gitlab.com/utsushi/utsushi/-/issues/98), but I felt it useful to mention here for any other NixOS people stumbling on this repo.

I'm trying to recompile with debug output according to https://gitlab.com/utsushi/utsushi/-/issues/10.

[Here's my patch](https://gist.githubusercontent.com/mwilsoncoding/ffdd83503ed3e34d5e7d6ee43e8f090b/raw/6c8e3765fc488fcaeb83e13214da9a5f4e8f46df/log.cpp.debug-patch).

And I apply it like so:
```
hardware.sane.extraBackends = with pkgs: [
  (utsushi.overrideAttrs (oldAttrs: rec {
    patches = [
      (fetchpatch {
        url = "https://gist.githubusercontent.com/mwilsoncoding/ffdd83503ed3e34d5e7d6ee43e8f090b/raw/6c8e3765fc488fcaeb83e13214da9a5f4e8f46df/log.cpp.debug-patch";
        sha256 = "1mzss9f0a98zvzal3pxrcix3g7h4kyr34p7lblqk0359hsprrq7s";
      })
    ];
  }))
];
```
It's failing at the moment, but, to save myself more duplicate keystrokes, you can check the output in the gitlab issue above.

Also, ~not sure if hugely important or not~ (it is), but nixpkgs is currently set up to utilize the `gitlab/utsushi/imagescan` source btw, not `gitlab/utsushi/utsushi` <- for anyone curious about where the code actually comes from.
