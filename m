From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: use external abc and simplify derivation
Date: Sat, 01 Feb 2020 12:57:26 +0000
Message-ID: <79007.c581027832@nixpkgs.nixlore.dev>
In-Reply-To: <79007@nixpkgs.nixlore.dev>
References: <79007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79007#issuecomment-581027832
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't see anything else using it (except people might invoke abc directly).

The PR introduces a check for compatibility, and fails if the rev doesn't match.

We could also do an overrideAttrs to explicitly hardcode abc's src in yosys, but I'm not sure that's necessary.
