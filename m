From: "shmish111" <shmish111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/riemann: refactor config
Date: Wed, 15 Aug 2018 13:15:02 +0000
Message-ID: <44341.c413193700@nixpkgs.nixlore.dev>
In-Reply-To: <44341@nixpkgs.nixlore.dev>
References: <44341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44341#issuecomment-413193700
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil I think it's fine to change to a single file and implicitly look in the directory that contains that file, I'll test it out.

Personally I think that adding all files explicitly is much uglier, I want to have a source directory and provide that to the config (plus the name of the main config file). Also, constructing a config file in nix is not very nice, Riemann config is not like 'config' in other context, it is a full application, 'config' is perhaps a bad name for it.
