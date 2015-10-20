From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow to install nix under custom NIX_STORE_DIR
Date: Tue, 20 Oct 2015 14:22:28 +0000
Message-ID: <10472.c149582635@nixpkgs.nixlore.dev>
In-Reply-To: <10472@nixpkgs.nixlore.dev>
References: <10472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10472#issuecomment-149582635
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it downloads a closure of Nix and unpacks it into the Nix store. Making those binaries relocatable is not feasible. In the future, you can hopefully get around this using private mount namespaces (i.e. bind-mounting your own /nix without root privileges).
