From: "sheerun" <sheerun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow nix-env -i to be interrupted using Control-C
Date: Wed, 05 Nov 2014 15:34:31 +0000
Message-ID: <2608.c61825320@nixpkgs.nixlore.dev>
In-Reply-To: <2608@nixpkgs.nixlore.dev>
References: <2608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2608#issuecomment-61825320
X-GitHub-Login: sheerun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra `nix-env` is not in the same process group as its children. That's why `Ctrl-C` doesn't work:

https://www.dropbox.com/s/7bk34ltx9sg2d4y/Screenshot%202014-11-05%2016.32.22.png?dl=0
