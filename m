From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glrnvim: init at 0.1.1
Date: Fri, 07 Jun 2019 20:46:50 +0000
Message-ID: <62785.rc291748878@nixpkgs.nixlore.dev>
In-Reply-To: <62785.patch.03804014a830@nixpkgs.nixlore.dev>
References: <62785@nixpkgs.nixlore.dev> <62785.patch.03804014a830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62785#discussion_r291748878
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20574,6 +20574,8 @@ in
>  
>    neovim-qt = libsForQt5.callPackage ../applications/editors/neovim/qt.nix { };
>  
> +  glrnvim = libsForQt5.callPackage ../applications/editors/neovim/glrnvim { };

```
glrnvim = callPackage ../applications/editors/neovim/glrnvim { };
```

Also it's not a QT package, so you should just call the top-level `callPackage`.
