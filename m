From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack overflow caused by `nixpkgs/.git/` directory
Date: Fri, 08 Jul 2016 12:36:33 +0000
Message-ID: <16570.c231348472@nixpkgs.nixlore.dev>
In-Reply-To: <16570@nixpkgs.nixlore.dev>
References: <16570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16570#issuecomment-231348472
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The culprit seems to be `commitIdFromGitRepo` -- if I fill [this binding](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/version.nix#L12) with garbage the problem goes away!

EDIT: thanks to @dezgeg for pointing this function out!
