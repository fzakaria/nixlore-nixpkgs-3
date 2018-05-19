From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: wrap with cc-wrapper to provide location of headers
Date: Sat, 19 May 2018 19:31:39 +0000
Message-ID: <40746.c390427286@nixpkgs.nixlore.dev>
In-Reply-To: <40746@nixpkgs.nixlore.dev>
References: <40746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40746#issuecomment-390427286
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just insert the expansion of `$NIX_CFLAGS_COMPILE $NIX_CXXSTDLIB_COMPILE` following the first occurrence of `--` in the arguments list, or append `-- $NIX_CFLAGS_COMPILE $NIX_CXXSTDLIB_COMPILE` if there is no occurrence of `--`? That seems *far* simpler and less fragile, even if it does encode a bit of cc-wrapper knowledge.
