From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frog: init at v0.13.7
Date: Thu, 17 Aug 2017 07:59:21 +0000
Message-ID: <28036.c322997707@nixpkgs.nixlore.dev>
In-Reply-To: <28036@nixpkgs.nixlore.dev>
References: <28036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28036#issuecomment-322997707
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, what happens is that nix-shell wants to run the output of the test. I have no idea why that happens, because for example

    nix-shell --keep-going -p languageMachines.frog

does not run the executable. I did't expect `nix-shell -p` to try to run text files as scripts. (Did you?)

The following works and seems sufficient:

    nix-build -A languageMachines.test '<nixpkgs>'

I think the nix-shell behaviour might be a bug.
