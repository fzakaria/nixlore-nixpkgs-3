From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to install a nixos module?
Date: Thu, 01 May 2014 07:58:37 +0000
Message-ID: <2460.c41888502@nixpkgs.nixlore.dev>
In-Reply-To: <2460@nixpkgs.nixlore.dev>
References: <2460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2460#issuecomment-41888502
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU, nixos modules have global side-effects (they affect the whole system, not just the environment of a single user). Thus, they cannot be installed with nix-env. You have to add them to /etc/nixos/configuration.nix and run "nixos-rebuild switch" to activate them.
