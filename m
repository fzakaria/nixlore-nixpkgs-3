From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sudo: define extra rules in Nix language
Date: Tue, 16 Jan 2018 08:31:37 +0000
Message-ID: <33905.rc161686673@nixpkgs.nixlore.dev>
In-Reply-To: <33905.patch.2ed7a7de16d8@nixpkgs.nixlore.dev>
References: <33905@nixpkgs.nixlore.dev> <33905.patch.2ed7a7de16d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33905#discussion_r161686673
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
> @@ -61,19 +168,35 @@ in
> [...]
>          # Keep SSH_AUTH_SOCK so that pam_ssh_agent_auth.so can do its magic.
>          Defaults env_keep+=SSH_AUTH_SOCK
>  
>          # "root" is allowed to do anything.
>          root        ALL=(ALL:ALL) SETENV: ALL
>  
> -        # Users in the "wheel" group can do anything.
> -        %wheel      ALL=(ALL:ALL) ${if cfg.wheelNeedsPassword then "" else "NOPASSWD: ALL, "}SETENV: ALL

It now generates this line:

```
wheel  ALL=(ALL:ALL) : ALL
```

which misses the `SETENV` prefix and is therefore invalid:

```
parse error in /nix/store/76iail0ygnc0f81xp4lr42jg2ac1vy92-sudoers-in near line 11
```

You can test this by running: `nix-build nixos/tests/misc.nix`
