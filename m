From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: add 'namespace' option to set interface netns
Date: Sat, 18 May 2019 09:45:38 +0000
Message-ID: <60983.rc285336287@nixpkgs.nixlore.dev>
In-Reply-To: <60983.rc285268516@nixpkgs.nixlore.dev>
References: <60983@nixpkgs.nixlore.dev> <60983.rc285268516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60983#discussion_r285336287
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -255,38 +270,43 @@ let
>            ${values.preSetup}
>  
>            ip link add dev ${name} type wireguard
> +          ${lib.optionalString (!isNull values.namespace) ''

Github has a 'suggestions' feature that is great for this sort of thing. Using that makes it really easy for the reviewee to apply your suggested changes.

```suggestion
          ${lib.optionalString !(isNull values.namespace) ''
```
