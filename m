From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R: Sys.which function fails
Date: Sun, 07 Apr 2019 09:14:41 +0000
Message-ID: <58963.c480573158@nixpkgs.nixlore.dev>
In-Reply-To: <58963@nixpkgs.nixlore.dev>
References: <58963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58963#issuecomment-480573158
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I think I found out what is going on. The store path for `which` *is* baked into R's base library, but the installed file is compiled and compressed, which obscures the path to Nix. Therefore, `which` ends up being unrecognized as a run-time dependency.
