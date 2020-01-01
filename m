From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh auto-completion for packages in environment not working
Date: Wed, 01 Jan 2020 21:42:54 +0000
Message-ID: <27587.c570085852@nixpkgs.nixlore.dev>
In-Reply-To: <27587@nixpkgs.nixlore.dev>
References: <27587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27587#issuecomment-570085852
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@makefu my current fix for that is.

```
programs.zsh.enableGlobalCompInit = lib.mkForce false;
home-manager.users.mainUser.home.file.".zshrc".text = ''
  autoload -U compinit && compinit
'';
```
It is fast but I don't like it.

I think the `autoload -U compinit && compinit` part just has to be called at the end by default. I will experiment and will create a pull-request at some point THIS YEAR!! :D
