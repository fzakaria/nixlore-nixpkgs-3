From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh: put custom options before generated options
Date: Fri, 11 Jan 2019 11:53:59 +0000
Message-ID: <53767.rc247090455@nixpkgs.nixlore.dev>
In-Reply-To: <53767.rc246865205@nixpkgs.nixlore.dev>
References: <53767@nixpkgs.nixlore.dev> <53767.rc246865205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53767#discussion_r247090455
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -203,6 +203,9 @@ in
>      # generation in the sshd service.
>      environment.etc."ssh/ssh_config".text =
>        ''
> +        ${cfg.extraConfig}

Ah right. Your version makes more sense.
