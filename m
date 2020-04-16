From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Fix postRun in acme certificate being ran at every run
Date: Thu, 16 Apr 2020 12:25:57 +0000
Message-ID: <85366.rc409514283@nixpkgs.nixlore.dev>
In-Reply-To: <85366.rc409513520@nixpkgs.nixlore.dev>
References: <85366@nixpkgs.nixlore.dev> <85366.rc409513520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85366#discussion_r409514283
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -336,7 +338,10 @@ in
>                            chmod ${fileMode} *.pem
>                            chown '${data.user}:${data.group}' *.pem
>  
> -                          ${data.postRun}
> +                          if [ "$KEY_CHANGED" = "yes" ]; then
> +                            : # noop in case postRun is empty

It’s a bash-ism you don’t know :)
It’s `noop`
