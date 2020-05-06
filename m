From: "ObserverOfTime" <ObserverOfTime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscordctl: init at 1.7.0
Date: Wed, 06 May 2020 08:33:39 +0000
Message-ID: <86943.rc420627236@nixpkgs.nixlore.dev>
In-Reply-To: <86943.patch.3e204f058955@nixpkgs.nixlore.dev>
References: <86943@nixpkgs.nixlore.dev> <86943.patch.3e204f058955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86943#discussion_r420627236
X-GitHub-Login: ObserverOfTime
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

The self-upgrade mechanism should be disabled.
```suggestion
    substituteInPlace betterdiscordctl --replace "/opt" "${pkgs.discord}/opt"
    substituteInPlace betterdiscordctl --replace "DISABLE_UPGRADE=" "DISABLE_UPGRADE=1"
```
Also, will `${pkgs.discord}` work if Discord isn't installed before betterdiscordctl?
And what about PTB and Canary?
