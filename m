From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `types.secretPath`
Date: Tue, 04 Feb 2020 20:34:26 +0000
Message-ID: <78640.rc374907684@nixpkgs.nixlore.dev>
In-Reply-To: <78640.rc371718962@nixpkgs.nixlore.dev>
References: <78640@nixpkgs.nixlore.dev> <78640.rc371718962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640#discussion_r374907684
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -625,6 +646,45 @@ rec {
>      addCheck = elemType: check: elemType // { check = x: elemType.check x && check x; };
>  
>    };
> +
> +  /* Explicitly define a secret path in the world-readable Nix store, allowing
> +     it to be used as a value for options of type secretPath.
> +  */
> +  secretInNixStore = path:

> in which case the secret can't be made world readable (though it already is on the remote host).

Judging from the examples in https://github.com/NixOS/nixpkgs/pull/78640#issuecomment-582063315, this seems to apply only to (iv). That one seems like a particularly inconvenient and insecure method.

A name like that seems ok. Which one is best may depend on whether or not the `{ _type = "secretPath"; }` idea is implemented.
