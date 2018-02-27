From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] default to including "man" in outputsToInstall
Date: Tue, 27 Feb 2018 16:43:53 +0000
Message-ID: <35884.c368943395@nixpkgs.nixlore.dev>
In-Reply-To: <35884@nixpkgs.nixlore.dev>
References: <35884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35884#issuecomment-368943395
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if you do this, `programs.man.enable = false;` in a NixOS configuration doesn't stop installing the manpages anymore. 

I don't know of an easier solution right now, though. Maybe `nix-env` itself should call into some `nixpkgs` function to build user environments (which could then look in `config.enableMan` or something to see whether manpages should be installed or not).

@edolstra ?
