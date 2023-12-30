From: "bugQ" <bugQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conflicting definitions for programs.ssh.askPassword in plasma5 and seahorse
Date: Sat, 30 Dec 2023 02:25:59 +0000
Message-ID: <75867.c1872430475@nixpkgs.nixlore.dev>
In-Reply-To: <75867@nixpkgs.nixlore.dev>
References: <75867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75867#issuecomment-1872430475
X-GitHub-Login: bugQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For anyone reading this in Oct 2022, the correct override is now:
> 
> ```
>   programs.ssh.askPassword = pkgs.lib.mkForce "${pkgs.ksshaskpass.out}/bin/ksshaskpass";
> ```
> 
> (ksshaskpass was moved out of plasma5 it appears)



> Or
> 
> ```
> programs.ssh.askPassword = pkgs.lib.mkForce "${pkgs.gnome.seahorse.out}/libexec/seahorse/ssh-askpass";
> ```

I'm grateful to know the latest workarounds (although `mkForce` is not necessary, because explicit options override implicit ones) but we all agree that it would be better to have a definitive solution to this problem, right ?

I know @worldofpeace has already abandoned their idea of per-session settings but it is exactly what I would want for my setup and I think it has potential to be useful for other DE-specific settings as well.
