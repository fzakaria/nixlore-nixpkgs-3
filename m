From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROOT 6.18.04 requires clang++?
Date: Wed, 25 Dec 2019 08:01:11 +0000
Message-ID: <76365.c568861204@nixpkgs.nixlore.dev>
In-Reply-To: <76365@nixpkgs.nixlore.dev>
References: <76365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76365#issuecomment-568861204
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having a similar problem with one of my editor's plugins:  `coc.nvim`. It has a python language server plugin, which uses `jedi` for auto-completion. When I use my editor, neovim, to edit any python file, a pop-up window would appear, asking me to install Python 3. But then auto-complete feature works without problem. 

Here's my `PATH` (I used `--daemon` when installing nix):
```
/Users/syp/bin:/Users/syp/.nix-profile/bin:/run/current-system/sw/bin:/nix/var/nix/profiles/default/bin:/usr/local/bin:/usr/bin:/usr/sbin:/bin:/sbin
```

I don't know what is trying to access the `/usr/bin/python3`, or `/usr/bin/clang++`,  explicitly in these two cases.
