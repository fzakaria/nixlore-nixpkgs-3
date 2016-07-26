From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam, aspcud: init packages for external solver
Date: Tue, 26 Jul 2016 09:10:23 +0000
Message-ID: <16938.c235207331@nixpkgs.nixlore.dev>
In-Reply-To: <16938@nixpkgs.nixlore.dev>
References: <16938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16938#issuecomment-235207331
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hakuch in general travis CI is only to catch low hanging fruit, it is not a requirement for merging. In this case, it does reveal a real problem, however. The reason you're not seeing this on your end is most likely that you're "only" doing a build test, which won't evaluate the meta attributes. To force evaluation of the meta attributes, you can do something like `nix-instantiate --eval --strict -A foo.meta`.
