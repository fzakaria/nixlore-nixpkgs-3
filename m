From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Initial home contents
Date: Thu, 14 Jun 2018 11:19:39 +0000
Message-ID: <41858.c397260201@nixpkgs.nixlore.dev>
In-Reply-To: <41858@nixpkgs.nixlore.dev>
References: <41858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41858#issuecomment-397260201
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This kind of imperative, one-time configuration mechanism seems pretty incompatible with the declarative approach in NixOS. As a general rule, the configuration resulting from a reconfiguration (`nixos-rebuild`) should be the same as from a install from scratch (`nixos-install`), but that's not the case here. For example, adding `.config/openbox/rc.xml` to `initialHomeContents` won't apply to existing users, so you get a divergence between configurations.
