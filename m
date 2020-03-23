From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] users-groups: add skel support via environment.etc.skel
Date: Mon, 23 Mar 2020 20:48:56 +0000
Message-ID: <78648.rc396747270@nixpkgs.nixlore.dev>
In-Reply-To: <78648.patch.f894883d9d09@nixpkgs.nixlore.dev>
References: <78648@nixpkgs.nixlore.dev> <78648.patch.f894883d9d09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78648#discussion_r396747270
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -83,6 +83,7 @@ in
>    ejabberd = handleTest ./xmpp/ejabberd.nix {};
>    elk = handleTestOn ["x86_64-linux"] ./elk.nix {};
>    env = handleTest ./env.nix {};
> +  environmentSkel = callTest ./environment-skel.nix {};

```suggestion
  environmentSkel = handleTest ./environment-skel.nix {};
```
