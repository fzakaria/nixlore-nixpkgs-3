From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ycmd: 2016-01-12 -> 2017-02-03
Date: Mon, 06 Feb 2017 08:43:18 +0000
Message-ID: <22463.c277616481@nixpkgs.nixlore.dev>
In-Reply-To: <22463@nixpkgs.nixlore.dev>
References: <22463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22463#issuecomment-277616481
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The majority of the third_party disk util is OmniSharpServer:

```
   26.2 MiB [##########] /OmniSharpServer
    3.9 MiB [#         ] /JediHTTP
    3.8 MiB [#         ] /python-future
    1.9 MiB [          ] /requests
    1.0 MiB [          ] /bottle
  844.0 KiB [          ] /gocode
  564.0 KiB [          ] /godef
  564.0 KiB [          ] /waitress
  380.0 KiB [          ] /argparse
  184.0 KiB [          ] /racerd
   28.0 KiB [          ] /frozendict
    4.0 KiB [          ] /tern_runtime
```

I almost wouldn't be opposed to vendoring some of the other deps though. In the PR I opened above, I think I'll probably just vendor JediHTTP, since it's not a legitimate python package (doesn't have a `setup.py`, and they're not likely to keep up to date with breaking changes in their deps, since they too vendor stuff...). With all that said, might make sense to use ycmd's vendored python deps too, but I've decided to stick with using our packaged versions for now.
