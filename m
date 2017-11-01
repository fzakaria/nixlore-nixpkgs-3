From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fails to compile readline 6.3 on nixos-unstable
Date: Wed, 01 Nov 2017 09:16:52 +0000
Message-ID: <31022.c341047407@nixpkgs.nixlore.dev>
In-Reply-To: <31022@nixpkgs.nixlore.dev>
References: <31022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31022#issuecomment-341047407
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had fixed the linking flag  for ncurses sooner but find libreadline.a was giving no results so I deduced it was supposed to come from the system. I double checked thanks to your comment and realized I missed this part that explains why readline.a is not available:
```
checking for gcc... gcc
checking whether the C compiler works... no
configure: error: in `/home/teto/scratch/gnureadline-6.3.3/rl/readline-lib':
configure: error: C compiler cannot create executables
See `config.log' for more details
```
It seems you are right I don t need the package either as it is included in python. I wonder if I should still put it in my own setup.py in case python doesn't embed it ?
I will fix the nixos package either way. Would using pkg-config upstream to detect ncurses  is doable or I should let nixos export the correct linker flags as I currently do:
```
    NIX_LDFLAGS=''
      $(pkg-config --libs ncurses readline)
    '';
```
