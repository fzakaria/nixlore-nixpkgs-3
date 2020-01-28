From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `types.secretPath`
Date: Tue, 28 Jan 2020 10:25:49 +0000
Message-ID: <78640.rc371718962@nixpkgs.nixlore.dev>
In-Reply-To: <78640.patch.c5069def22af@nixpkgs.nixlore.dev>
References: <78640@nixpkgs.nixlore.dev> <78640.patch.c5069def22af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640#discussion_r371718962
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

Some of us are conditioned to recognize that this is dangerous, but newcomers aren't.

```suggestion
  makeWorldReadable = path:
```
