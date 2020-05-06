From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscordctl: init at 1.7.0
Date: Wed, 06 May 2020 11:17:49 +0000
Message-ID: <86943.rc420714014@nixpkgs.nixlore.dev>
In-Reply-To: <86943.rc420627236@nixpkgs.nixlore.dev>
References: <86943@nixpkgs.nixlore.dev> <86943.rc420627236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86943#discussion_r420714014
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/betterdiscordctl/default.nix b/pkgs/tools/misc/betterdiscordctl/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "bb010g";
> +    repo = "betterdiscordctl";
> +    rev = "v${version}";
> +    sha256 = "0qbas7gbjpi688vmsq4yjbycc0g84zkilsfiikvjmj3nfcmy2xh6";
> +  };
> +
> +  patchPhase = ''
> +    substituteInPlace betterdiscordctl --replace "/opt" "${pkgs.discord}/opt"

> The self-upgrade mechanism should be disabled.

Will do :+1: 

> Also, will ${pkgs.discord} work if Discord isn't installed before betterdiscordctl?

It fetches Discord if it isn't installed already.

> And what about PTB and Canary?

Look like we need to do something like [Discord itself](https://github.com/NixOS/nixpkgs/tree/bd4145016d137310be083a5e11062fdd2e07ba77/pkgs/applications/networking/instant-messengers/discord) to support that. I'll work on that in a bit.
