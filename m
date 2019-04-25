From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonmail-bridge 1.1.3-1 goroutine abort on main start
Date: Thu, 25 Apr 2019 13:21:38 +0000
Message-ID: <60079.c486670090@nixpkgs.nixlore.dev>
In-Reply-To: <60079@nixpkgs.nixlore.dev>
References: <60079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60079#issuecomment-486670090
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah okay, that is actually great. I thought the error was introduced with 1.1.3-1 :see_no_evil: 

> Thank you for your reply @GRBurst, changing `LC_ALL` gives me the same crash but also this extra line of output: `/nix/store/cinw572b38aln37glr0zb8lxwrgaffl4-bash-4.4-p23/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)`

so I there is an issue with locales on other systems, see https://github.com/NixOS/nixpkgs/issues/32848

it may be possible to fix this issue by adding `glibcLocales` to the package.
