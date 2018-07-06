From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-url cannot be called in buildPhase
Date: Fri, 06 Jul 2018 03:57:47 +0000
Message-ID: <43093.c402918683@nixpkgs.nixlore.dev>
In-Reply-To: <43093@nixpkgs.nixlore.dev>
References: <43093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43093#issuecomment-402918683
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am assuming this has to do with single vs multi-user nix mode. In multi-user mode the nix-daemon will spawn the builds using the build users (which cannot connect back to nix-daemon) but on macOS, the builds are (presumably) running as the current user (which can connect).
