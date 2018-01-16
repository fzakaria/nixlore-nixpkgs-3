From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sudo: define extra rules in Nix language
Date: Tue, 16 Jan 2018 09:11:00 +0000
Message-ID: <33905.rc161695235@nixpkgs.nixlore.dev>
In-Reply-To: <33905.rc161686673@nixpkgs.nixlore.dev>
References: <33905@nixpkgs.nixlore.dev> <33905.rc161686673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33905#discussion_r161695235
X-GitHub-Login: lschuermann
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

Oh, I actually didn't test it with a command in the `options` syntax but with an empty list of options. Now it should work as expected and I even pass the `SETENV` option.

Prior to this change, it generated
```
%wheel      ALL=(ALL:ALL) NOPASSWD: ALL, SETENV: ALL
```

Now, the line looks like
```
%wheel  ALL=(ALL:ALL)   NOPASSWD:SETENV: ALL
```
which should have the exact same effect.

All the tests defined in `nixos/tests/misc.nix` are succeeding too.
