From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: automatically setup privilege delegation
Date: Mon, 09 Mar 2020 10:01:32 +0000
Message-ID: <79759.rc389560957@nixpkgs.nixlore.dev>
In-Reply-To: <79759.patch.733acfa140d5@nixpkgs.nixlore.dev>
References: <79759@nixpkgs.nixlore.dev> <79759.patch.733acfa140d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79759#discussion_r389560957
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sanoid.nix b/nixos/tests/sanoid.nix
> @@ -38,7 +38,7 @@ in {
>  
>        services.syncoid = {
>          enable = true;
> -        sshKey = "/root/.ssh/id_ecdsa";
> +        sshKey = "/tmp/id_ecdsa";

Because people sometimes copy configuration from tests:

```suggestion
        sshKey = "/var/lib/syncoid/id_ecdsa";
```
