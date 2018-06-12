From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Add more ssh-keygen params
Date: Tue, 12 Jun 2018 04:08:30 +0000
Message-ID: <41745.rc194609942@nixpkgs.nixlore.dev>
In-Reply-To: <41745.patch.1846a85b77c6@nixpkgs.nixlore.dev>
References: <41745@nixpkgs.nixlore.dev> <41745.patch.1846a85b77c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41745#discussion_r194609942
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -356,7 +360,14 @@ in
>  
>                  ${flip concatMapStrings cfg.hostKeys (k: ''
>                    if ! [ -f "${k.path}" ]; then
> -                      ssh-keygen -t "${k.type}" ${if k ? bits then "-b ${toString k.bits}" else ""} -f "${k.path}" -N ""
> +                      ssh-keygen\

style nit: have a space between the `\` continuation at the end of each line
