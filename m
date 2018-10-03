From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeself: backport megastep/makeself#142
Date: Wed, 03 Oct 2018 09:54:52 +0000
Message-ID: <45285.rc222250077@nixpkgs.nixlore.dev>
In-Reply-To: <45285.rc221802932@nixpkgs.nixlore.dev>
References: <45285@nixpkgs.nixlore.dev> <45285.rc221802932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45285#discussion_r222250077
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/makeself/default.nix b/pkgs/applications/misc/makeself/default.nix
> @@ -11,7 +11,9 @@ stdenv.mkDerivation rec {
>      sha256 = "1lw3gx1zpzp2wmzrw5v7k31vfsrdzadqha9ni309fp07g8inrr9n";
>    };
>  
> -  patchPhase = ''
> +  patches = [ ./Use-rm-from-PATH.patch ];

Ok. Please add:

```
# backported from https://github.com/megastep/makeself/commit/77156e28ff21231c400423facc7049d9c60fd1bd
```

comment so know we can remove this later.
