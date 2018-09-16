From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim-tsx: init at 2017-03-16
Date: Sun, 16 Sep 2018 14:21:41 +0000
Message-ID: <46728.rc217915996@nixpkgs.nixlore.dev>
In-Reply-To: <46728.rc217906261@nixpkgs.nixlore.dev>
References: <46728@nixpkgs.nixlore.dev> <46728.rc217906261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46728#discussion_r217915996
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -375,17 +375,6 @@
>      };
>    };
>  
> -  deoplete-jedi = buildVimPluginFrom2Nix {

I think there is a bug in the vim updater. I've been trying to add some vim packages and ./updater.py removed some untouched plugins (supertab for instance) from generated.nix which makes the updater fails teh second time. Maybe it should generate a diff and ask for confimaton before overwriting the generated.nix.
