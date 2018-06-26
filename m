From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update configuration-common.nix
Date: Tue, 26 Jun 2018 20:48:39 +0000
Message-ID: <42629.c400457126@nixpkgs.nixlore.dev>
In-Reply-To: <42629@nixpkgs.nixlore.dev>
References: <42629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42629#issuecomment-400457126
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 Thanks! In the `shake`example, doCheck is always `false` isn't ? So I guess in my case it would be:
`filecache = overrideCabal super.filecache(drv: { doCheck = !pkgs.stdenv.isDarwin; });`.
