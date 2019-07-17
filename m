From: "barakber" <barakber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Proposal: Engineering a Common "Plugin" Infrastructure
Date: Wed, 17 Jul 2019 17:04:03 +0000
Message-ID: <59344.c512384348@nixpkgs.nixlore.dev>
In-Reply-To: <59344@nixpkgs.nixlore.dev>
References: <59344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59344#issuecomment-512384348
X-GitHub-Login: barakber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure.  `packInstall` is a Nix function that is using https://www.swi-prolog.org/pldoc/man?section=prologpack from the shell, to install a list of "packs" (from https://www.swi-prolog.org/pack/list) during the installation phase of the SWI-prolog Nix derivation.
The goal is really to have a "swipl.withPackages" that does all pack_install()s for you.
