From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `types.secretPath`
Date: Tue, 04 Feb 2020 18:35:58 +0000
Message-ID: <78640.rc374849115@nixpkgs.nixlore.dev>
In-Reply-To: <78640.rc371718962@nixpkgs.nixlore.dev>
References: <78640@nixpkgs.nixlore.dev> <78640.rc371718962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640#discussion_r374849115
X-GitHub-Login: infinisil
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

I originally didn't choose that because world-readable sounds like literally everybody can read it, but really it's just the people that have access to the machine.

Also, secrets don't have to be present on the evaluation host, in which case the secret can't be made world readable (though it already is on the remote host).

I think it's also important to clearly indicate what a function does, and this function does "Allow a secret path to be in the nix store, potentially importing it first". Though I like the idea of better indicating that it's it's not secure in general.

How about:
- `storeExposedSecret`
- `nixStoreExposedSecret`
- `unprotectedStoreSecret`
- `insecureStoreSecret`
- `secretInUnprotectedStore`
- `secretInUnprotectedNixStore`
- `exposedStoreSecret`
