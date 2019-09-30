From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/cmt: Update error message when enabling cmt and plasma5
Date: Mon, 30 Sep 2019 04:13:26 +0000
Message-ID: <70047.rc329403323@nixpkgs.nixlore.dev>
In-Reply-To: <70047@nixpkgs.nixlore.dev>
References: <70047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70047#discussion_r329403323
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/hardware/cmt.nix b/nixos/modules/services/x11/hardware/cmt.nix
> @@ -30,6 +30,7 @@ in {
>  
>    config = mkIf cfg.enable {
>  
> +    services.xserver.libinput.enable = false; #plasma5.nix enables libinput by default which is incompatible with cmt.nix

We have this assertion below
`!config.services.xserver.libinput.enable`
which produces a message
```
cmt and libinput are incompatible, you cannot enable both (in services.xserver).
```

I think the actual issue is the module doesn't prompt the user to do any proactive change.
Can we change the message so it tells the users to disable `services.xserver.libinput.enable`?
