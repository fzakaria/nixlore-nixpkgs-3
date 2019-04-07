From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomobile: init at 20190319-167ebed
Date: Sun, 07 Apr 2019 22:04:10 +0000
Message-ID: <59018.c480633798@nixpkgs.nixlore.dev>
In-Reply-To: <59018@nixpkgs.nixlore.dev>
References: <59018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59018#issuecomment-480633798
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a trace for the failure:

```
error: while evaluating anonymous function at /Users/samuel/tmp/ofborg/ofborg/src/outpaths.nix:44:12, called from undefined position:
while evaluating anonymous function at /Users/samuel/tmp/nixpkgs/nixpkgs-PR59018/pkgs/top-level/release-lib.nix:121:6, called from /Users/samuel/tmp/nixpkgs/nixpkgs-PR59018/lib/attrsets.nix:292:43:
while evaluating 'hydraJob' at /Users/samuel/tmp/nixpkgs/nixpkgs-PR59018/lib/customisation.nix:157:14, called from /Users/samuel/tmp/nixpkgs/nixpkgs-PR59018/pkgs/top-level/release-lib.nix:121:14:
while evaluating the attribute 'drvPath' at /Users/samuel/tmp/nixpkgs/nixpkgs-PR59018/lib/customisation.nix:174:13:
while evaluating the attribute 'drvPath' at /Users/samuel/tmp/nixpkgs/nixpkgs-PR59018/lib/customisation.nix:141:13:
while evaluating the attribute 'buildInputs' of the derivation 'gomobile-20190319-167ebed' at /Users/samuel/tmp/nixpkgs/nixpkgs-PR59018/lib/attrsets.nix:194:41:
cannot coerce a function to a string, at /Users/samuel/tmp/nixpkgs/nixpkgs-PR59018/lib/attrsets.nix:194:41
```

It's related to the `meta.platform` attribute.

Of note, it shouldn't really be `unix` unless it is known to build and work on all unices. If you meant "works on Linux and macOS" it would be more prudent to concat linux and darwin's platforms. e.g. `platforms = platforms.linux ++ platforms.darwin;`.

I'm not sure why the `unix` platform fails like that, but using `linux` instead does eval.
