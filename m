From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: Prefer to load Nix libcrypto
Date: Wed, 17 Jan 2018 08:49:58 +0000
Message-ID: <33971.c358236983@nixpkgs.nixlore.dev>
In-Reply-To: <33971@nixpkgs.nixlore.dev>
References: <33971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33971#issuecomment-358236983
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I'm all for this patch, I still don't like that master Salt update, even without version bump, (Nix Salt) can cause minion side breakages (when using Nix minion Salt). This probably doesn't happen often because of delayed garbage collection on minions, but if minions remove garbage ASAP, the breakage threat is real.

Also, now I think this isn't Salt issue (Salt can compare library versions for integrity check), and it isn't Nix issue (it does it's job - perfect dependency specification).

The patch in https://github.com/NixOS/nixpkgs/pull/33972 looks interesting, but which `libcrypto` version does it return?
