From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sift: init at 0.8.0
Date: Sat, 25 Jun 2016 18:36:19 +0000
Message-ID: <16500.c228564013@nixpkgs.nixlore.dev>
In-Reply-To: <16500@nixpkgs.nixlore.dev>
References: <16500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16500#issuecomment-228564013
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@carlsverre if you're on NixOS, setting `nix.useChroot` or `nix.useSandbox` (in recent versions, the former is an alias of the latter) instructs the Nix daemon to run builds in a sandboxed environment. This is to identify implicit assumptions about the build environment.

For new packages, the nox step is indeed redundant.
