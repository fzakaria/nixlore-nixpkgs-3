From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv preHook: only define $NIX_ENFORCE_PURITY if it hasn't yet been set
Date: Thu, 10 Mar 2016 08:57:54 +0000
Message-ID: <13583.c194741932@nixpkgs.nixlore.dev>
In-Reply-To: <13583@nixpkgs.nixlore.dev>
References: <13583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13583#issuecomment-194741932
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I think defining `NIX_ENFORCE_PURITY = false;` won't be enough in this case, as `false` gets converted to the empty bash string by nix, and `:-` considers those "null strings" the same way as undefined variables.

With this PR, `NIX_ENFORCE_PURITY = "0";` should work. I don't much like the inconsistency in handling booleans by our stdenv, but it was there _before_ this PR already.
