From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh: put custom options before generated options
Date: Mon, 18 Feb 2019 11:19:16 +0000
Message-ID: <53767.rc257654307@nixpkgs.nixlore.dev>
In-Reply-To: <53767.rc256975959@nixpkgs.nixlore.dev>
References: <53767@nixpkgs.nixlore.dev> <53767.rc256975959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53767#discussion_r257654307
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -203,6 +203,9 @@ in
>      # generation in the sshd service.
>      environment.etc."ssh/ssh_config".text =
>        ''
> +        ${cfg.extraConfig}
> +
> +        Host *

The `Host *` is so the following config options apply to all hosts if they haven't been set before. For example if `cfg.extraConfig` is:
```
Host example.com
    Port 10022
```

then the options below would only apply to `example.com` without the `Host *` - ssh options are not indentation sensitive, that is just for readability.
