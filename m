From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Provide users.setupHomeScript option
Date: Thu, 20 Aug 2015 21:10:58 +0000
Message-ID: <9073.c133176264@nixpkgs.nixlore.dev>
In-Reply-To: <9073@nixpkgs.nixlore.dev>
References: <9073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9073#issuecomment-133176264
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But how we wll get dotfiles? ln them from /etc?

2015-08-20 18:01 GMT+03:00 Jan Malakhovski notifications@github.com:

> Actually, this is already kinda supported in NixOS since 8f50d80
> https://github.com/NixOS/nixpkgs/commit/8f50d803ef9c94fb82909e22b603982a0a522aea
> .
> 
> in configuration.nix:
> 
> environment.etc = [
>   { source = ./software/config/vimrc;
>     target = "skel/.vimrc"; }
>   { source = ./software/config/zshrc;
>     target = "skel/.zshrc"; }
> }
> 
> security.pam.services.login.makeHomeDir = true;
> 
> users.extraUsers."me" = {
>   uid = 1000;
>   group = "mygroup";
>   useDefaultShell = true;
>   home = "/home/me";
>   createHome = false; # !!!! this is the crux
> };
> 
> And the home dir will be created the first time you login.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/9073#issuecomment-133042024.

## 

Sincerely,
Arseniy Seroka
