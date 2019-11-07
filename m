From: "mebubo" <mebubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-agent: add agentPKCS11Whitelist option
Date: Thu, 07 Nov 2019 21:09:33 +0000
Message-ID: <71139.rc343875667@nixpkgs.nixlore.dev>
In-Reply-To: <71139.patch.8120184bf176@nixpkgs.nixlore.dev>
References: <71139@nixpkgs.nixlore.dev> <71139.patch.8120184bf176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71139#discussion_r343875667
X-GitHub-Login: mebubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -241,6 +251,7 @@ in
>              ExecStart =
>                  "${cfg.package}/bin/ssh-agent " +
>                  optionalString (cfg.agentTimeout != null) ("-t ${cfg.agentTimeout} ") +
> +                optionalString (cfg.agentPKCS11Whitelist != null) ("-P ${cfg.agentPKCS11Whitelist} ")

@philandstuff, @globin, looks like there is a `+` missing at the end of the line, and it leads to

```
error: attempt to call something which is not a function but a string, at .../nixpkgs/nixos/modules/programs/ssh.nix:254:17
```
