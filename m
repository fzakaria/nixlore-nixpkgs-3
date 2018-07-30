From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release: use real paths of netboot files
Date: Mon, 30 Jul 2018 20:41:52 +0000
Message-ID: <44089.c409003021@nixpkgs.nixlore.dev>
In-Reply-To: <44089@nixpkgs.nixlore.dev>
References: <44089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44089#issuecomment-409003021
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you're okay to use outside build products:

https://github.com/NixOS/hydra/blob/a3efdcdfd910aabd3001467864eaf2990f6c57a2/src/hydra-queue-runner/build-result.cc#L64-L7

at least for now. Maybe just get rid of the symlinkJoin stuff and just do runCommand though?
