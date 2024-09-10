From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `types.secretPath`
Date: Tue, 10 Sep 2024 11:37:16 +0000
Message-ID: <78640.rc1751784138@nixpkgs.nixlore.dev>
In-Reply-To: <78640.rc371718962@nixpkgs.nixlore.dev>
References: <78640@nixpkgs.nixlore.dev> <78640.rc371718962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640#discussion_r1751784138
X-GitHub-Login: Scrumplex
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

I would like to see the word `insecure` here. `insecureStoreSecret` is good in my book
