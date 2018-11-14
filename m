From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellSrc2nix: disallow substitutes
Date: Wed, 14 Nov 2018 10:41:42 +0000
Message-ID: <49829.c438618036@nixpkgs.nixlore.dev>
In-Reply-To: <49829@nixpkgs.nixlore.dev>
References: <49829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49829#issuecomment-438618036
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this already be covered by `preferLocalBuild`? According to [the manual](https://nixos.org/nix/manual/#sec-advanced-attributes):
>    If this attribute is set to true, it has two effects. First, the derivation will always be built, not substituted, even if a substitute is available. Second, if distributed building is enabled, then, if possible, the derivaton will be built locally instead of forwarded to a remote machine. This is appropriate for trivial builders where the cost of doing a download or remote build would exceed the cost of building locally.
