From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: stop pre-pending "haskell-" to package names
Date: Sun, 30 Aug 2015 01:35:20 +0000
Message-ID: <9538.c136070217@nixpkgs.nixlore.dev>
In-Reply-To: <9538@nixpkgs.nixlore.dev>
References: <9538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9538#issuecomment-136070217
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dfoxfranke, yes, exactly. The `name` attributes of those derivations are invisible inside of Nix; the only ones who might ever see them are users who run `nix-env -f "<nixpkgs>" -qa -A haskellPackages`.
