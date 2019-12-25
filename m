From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-manual-combined fails to build after awstats update
Date: Wed, 25 Dec 2019 19:11:42 +0000
Message-ID: <76493.c568923972@nixpkgs.nixlore.dev>
In-Reply-To: <76493@nixpkgs.nixlore.dev>
References: <76493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76493#issuecomment-568923972
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this issue was resolved in https://github.com/NixOS/nixpkgs/pull/76500

@aristaeus there is one more issue with docs - a warning
```
trace: warning: Option `services.awstats.configs.<name>.extraConfig' has no description.
```
What should it be?

You can test manual builds with
```
$ cd nixpkgs
$ nix-build ./nixos --arg configuration '{ boot.isContainer = true; documentation.nixos.enable = true; }' \
    -A config.system.build.manual.manual
```
