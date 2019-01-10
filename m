From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh: put custom options before generated options
Date: Thu, 10 Jan 2019 18:09:35 +0000
Message-ID: <53767.rc246865205@nixpkgs.nixlore.dev>
In-Reply-To: <53767.patch.de7abf63b887@nixpkgs.nixlore.dev>
References: <53767@nixpkgs.nixlore.dev> <53767.patch.de7abf63b887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53767#discussion_r246865205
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

```suggestion
        # To allow users to override existing configuration, we prepend `extraConfig`.
        ${cfg.extraConfig}
```
