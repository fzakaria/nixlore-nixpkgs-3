From: "crawford" <crawford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: add support for non-default bins
Date: Mon, 24 Feb 2020 14:59:39 +0000
Message-ID: <80869.c590363417@nixpkgs.nixlore.dev>
In-Reply-To: <80869@nixpkgs.nixlore.dev>
References: <80869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80869#issuecomment-590363417
X-GitHub-Login: crawford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me clarify. Cargo _will_ build both binaries with the `--bins` flag (each one will have the respective name specified in Cargo.toml). The issue is just that if I install the sccache derivation, I won’t be able to install the (as of yet nonexistent) sccache-dist derivation (due to both providing `sccache`).
