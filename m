From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable split-output builds for all haskellPackages
Date: Sat, 08 Jul 2017 08:11:36 +0000
Message-ID: <27196.c313842151@nixpkgs.nixlore.dev>
In-Reply-To: <27196@nixpkgs.nixlore.dev>
References: <27196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27196#issuecomment-313842151
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghcjs has references to `$out/doc` (which doesn't exist) everywhere in the html, which is present in `$doc/share/doc`, it obeyed the `--docdir=` for installation, but not for the paths embedded into itself

we will need to either fix ghcjs, or make the doc output optional
