From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pijul: 0.8 -> 0.10
Date: Sat, 28 Apr 2018 13:06:30 +0000
Message-ID: <39317.c385174606@nixpkgs.nixlore.dev>
In-Reply-To: <39317@nixpkgs.nixlore.dev>
References: <39317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39317#issuecomment-385174606
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also has its upsides, such as faster compilation, and factoring out common parts of Rust crates.

One issue is redundancy, as an important part of this code describes packages that are probably used by other crates.

Another option would be to generate Nix expressions for all of crates.io (each would be *much* smaller), include that in nixpkgs (like what is done for Haskell packages), and then have much smaller package descriptions.
