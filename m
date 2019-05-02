From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] add patchwork
Date: Thu, 02 May 2019 13:13:35 +0000
Message-ID: <59111.c488667544@nixpkgs.nixlore.dev>
In-Reply-To: <59111@nixpkgs.nixlore.dev>
References: <59111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59111#issuecomment-488667544
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i tested `3.11.4` with `nix-env -f . -iA patchwork`

running this version has a lot fewer errors than newer version(s): https://github.com/ssbc/patchwork/issues/972

tried adding `git-ssb` but it didn't help (build time vs. run time path differences?), i don't think it is needed as it is debug info (check comment thread)

moved the derivation to `networking/ssb/patchwork`

fixed `maintainer-list.nix`

don't think `appimageTools` is correct here as we are consuming not building an app image
