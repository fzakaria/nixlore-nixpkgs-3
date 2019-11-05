From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird + Enigmail not able to interact with gpg-agent because of pinentry - KDE plasma
Date: Tue, 05 Nov 2019 16:26:02 +0000
Message-ID: <72839.c549898027@nixpkgs.nixlore.dev>
In-Reply-To: <72839@nixpkgs.nixlore.dev>
References: <72839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72839#issuecomment-549898027
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is indeed a duplicate of #72765. Make sure you have `programs.gnupg.agent.enable = true;` in your `configuration.nix` as per [release notes](https://github.com/NixOS/nixpkgs/blob/a692029726e85656dec6e350b9c4a90cfa0c43b8/nixos/doc/manual/release-notes/rl-2003.xml#L95-L100), and then kill the running `gnupg-agent`. (Also make sure you are not setting `GNUPGHOME` environment variable.)
