From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rust-analyzer: init at unstable-2020-03-09
Date: Tue, 10 Mar 2020 17:13:19 +0000
Message-ID: <77752.c597205673@nixpkgs.nixlore.dev>
In-Reply-To: <77752@nixpkgs.nixlore.dev>
References: <77752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77752#issuecomment-597205673
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer 
> ..., but I just really don't like having 2200+ lines for a single package

How about doing something like `rustPlatform.buildRustPackage` do?
We can use a `nodeSha256` or similar to lock dependencies (that is, `node_modules`), then simply use `npm install` to produce them with network, which is allowed in a fixed output derivation.
