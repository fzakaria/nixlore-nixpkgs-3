From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Add more ssh-keygen params
Date: Tue, 12 Jun 2018 04:08:01 +0000
Message-ID: <41745.rc194609899@nixpkgs.nixlore.dev>
In-Reply-To: <41745.patch.1846a85b77c6@nixpkgs.nixlore.dev>
References: <41745@nixpkgs.nixlore.dev> <41745.patch.1846a85b77c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41745#discussion_r194609899
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -209,7 +213,7 @@ in
>  
>        authorizedKeysFiles = mkOption {
>          type = types.listOf types.str;
> -        default = [];
> +        default = [ ".ssh/authorized_keys" ".ssh/authorized_keys2" "/etc/ssh/authorized_keys.d/%u" ];

See https://github.com/NixOS/nixpkgs/pull/10155 for how this works; any values set in `authorizedKeysFiles` are merged into the default, and I don't think we are likely to change this behavior soon due to backwards compatability, so please undo this change. However, since this makes at least 2 people confused by this, I think a documentation update would be great!
