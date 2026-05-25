From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waterfox: init at 6.7.11
Date: Mon, 25 May 2026 09:13:42 +0000
Message-ID: <475318.c4533071439@nixpkgs.nixlore.dev>
In-Reply-To: <475318@nixpkgs.nixlore.dev>
References: <475318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475318#issuecomment-4533071439
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260525091342.FB04Zs9WsRBkEXD-diOQHFjC8p6BzFpz_F0VEMg9NV8@z>

We don't use the provided `.mozconfig` for this and other browser for a good reason. Our env vars and configure flags come from [buildMozillaMach](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-mozilla-mach/default.nix) as there needs to be a lot more things set to integrate browsers properly into Nix(OS). Most of the flags are already taken care of by this and others can be put into the wrapper or added to `extraConfigureFlags`.
