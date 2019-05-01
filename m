From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rambox-pro: init at 1.1.2
Date: Wed, 01 May 2019 18:00:46 +0000
Message-ID: <60380.rc280156376@nixpkgs.nixlore.dev>
In-Reply-To: <60380.rc280155381@nixpkgs.nixlore.dev>
References: <60380@nixpkgs.nixlore.dev> <60380.rc280155381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60380#discussion_r280156376
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/pro.nix b/pkgs/applications/networking/instant-messengers/rambox/pro.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [ autoPatchelfHook makeWrapper nodePackages.asar ];
> +
> +  src = fetchurl {
> +    url = "https://github.com/ramboxapp/download/releases/download/v${version}/RamboxPro-${version}-linux-x64.tar.gz";
> +    sha256 = "0rrfpl371hp278b02b9b6745ax29yrdfmxrmkxv6d158jzlv0dlr";
> +  };
> +
> +  patches = [ ./fix-bash-args.patch ];

Looks sensible - nope - I see no reason to add unnecessarily complexity if it can just be patched out with a string replace.

Looks good! 👍
