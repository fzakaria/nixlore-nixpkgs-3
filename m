From: "guyzmo" <guyzmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs search hanging the system
Date: Tue, 26 Jul 2016 17:39:15 +0000
Message-ID: <6515.c235345792@nixpkgs.nixlore.dev>
In-Reply-To: <6515@nixpkgs.nixlore.dev>
References: <6515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6515#issuecomment-235345792
X-GitHub-Login: guyzmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sadly yes, it still is… and I have not a clue of what would be causing this. I guess it could be system related, having it hang the system on heavy I/O. 

But if I'm right, why would `nix-env` do such a heavy I/O burden at each call? I mean, no other package manager is causing this hang, only nix. Eventually, if someone could help me split the process of `nix-env` step by step so we could identify which part of the search is causing this, I might discover what is causing the hang (and discover what is causing the I/O load).
