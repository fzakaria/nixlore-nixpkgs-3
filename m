From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Uninformative error "operation is only supported by LocalStore" after 17.09->18.09 upgrade
Date: Mon, 22 Oct 2018 01:05:02 +0000
Message-ID: <48470.c431720195@nixpkgs.nixlore.dev>
In-Reply-To: <48470@nixpkgs.nixlore.dev>
References: <48470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48470#issuecomment-431720195
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it helps, here's what's at line 177 of /nix/store/jq2zax1hqmv6swj6kk6cnaq9rx8az1s7-nixos-unstable-19.03pre155123.32bcd72bf28/nixos-unstable/pkgs/stdenv/generic/make-derivation.nix (referenced by the error message):

    name = assert validity.handled && (separateDebugInfo -> stdenv.hostPlatform.isLinux); name + lib.optionalString
