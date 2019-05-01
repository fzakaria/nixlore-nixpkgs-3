From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rambox-pro: init at 1.1.2
Date: Wed, 01 May 2019 17:23:40 +0000
Message-ID: <60380.rc280144475@nixpkgs.nixlore.dev>
In-Reply-To: <60380.rc280140551@nixpkgs.nixlore.dev>
References: <60380@nixpkgs.nixlore.dev> <60380.rc280140551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60380#discussion_r280144475
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix b/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [ autoPatchelfHook makeWrapper nodePackages.asar ];
> +
> +  src = fetchurl {
> +    url = "https://github.com/ramboxapp/download/releases/download/v${version}/RamboxPro-${version}-linux-x64.tar.gz";
> +    sha256 = "0rrfpl371hp278b02b9b6745ax29yrdfmxrmkxv6d158jzlv0dlr";
> +  };
> +
> +  patches = [ ./remove-bash-args.patch ];

There may be another approach and I do understand the resistance to patches *but* sadly patchShebangs misses these two (of many) sadly and fails to patch them properly.

If this behaviour is "fixed" (more of a feature request to be fair) we can remove this patch but until then I do believe this is the cleanest method simply because it needs to change things on line 1 (which could be done other ways) but also add a `set [mode]` line further down in both scripts.

I'm completely open to ideas on how this could be achieved better - this is just the best I could come up with so far.
