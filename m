From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Itk: 5.0.1 -> 5.1.0
Date: Tue, 28 Apr 2020 16:48:40 +0000
Message-ID: <86142.c620726978@nixpkgs.nixlore.dev>
In-Reply-To: <86142@nixpkgs.nixlore.dev>
References: <86142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86142#issuecomment-620726978
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jonringer -- `pkgconfig` now propagated.

Hm. This means it will only be available to all nix-builds depending on it, but not at runtime when using `nix run nixpkgs.itk`. If we want the latter we probably will need to add the pkg-config PATH to the makeWrapperArgs, right?
