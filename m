From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: added a derivation to install the terminfo only.
Date: Wed, 04 Feb 2015 14:39:19 +0000
Message-ID: <6141.c72864461@nixpkgs.nixlore.dev>
In-Reply-To: <6141@nixpkgs.nixlore.dev>
References: <6141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6141#issuecomment-72864461
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The purpose of this separate derivation is to avoid installing heavy dependencies like gtk (especially on headless servers).
I'm not familiar with multiple outputs derivations, but in the end, `default.nix` and `terminfo.nix` have little in common (version and meta only). I'm not sure factorizing them into a single derivation is worth it.
