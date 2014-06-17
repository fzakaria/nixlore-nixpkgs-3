From: "tailhook" <tailhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix vimPlugins
Date: Tue, 17 Jun 2014 19:41:01 +0000
Message-ID: <2984.c46355118@nixpkgs.nixlore.dev>
In-Reply-To: <2984@nixpkgs.nixlore.dev>
References: <2984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2984#issuecomment-46355118
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see basically three ways to achieve automatic installation:
1. Adding the following to config:
```
set rtp+=~/.nix-profile/vim-plugins/*
```
Unfortunately command-t plugin doesn't work in this case (I'm not sure why it fails, others work)
1. Compose a vimrc by adding a line with `set rtp+=` for each plugin. IIUC this means that plugins would be enabled in config not just installing them using `nix-env`
2. Install each package not in `vim-plugins/<plugin_name>` but directly into `vim-plugins` like all other distributions do AFAIK (I mean they use shared directory for all plugins)
