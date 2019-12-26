From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROOT 6.18.04 requires clang++?
Date: Thu, 26 Dec 2019 02:09:13 +0000
Message-ID: <76365.c568949300@nixpkgs.nixlore.dev>
In-Reply-To: <76365@nixpkgs.nixlore.dev>
References: <76365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76365#issuecomment-568949300
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I understand now. In the case of late-binding, `root` would search for `clang++` from the `$PATH`. If I don't install `clang` in my nix environment, it would default to Apple's stub `clang`, thus I would have that pop-up window.

I think this problem is solved.

BTW, How did you generate that tree graph for `root`? I want to do a similar study to `neovim` to figure out at which stage it invokes a late-binding `python3`.
