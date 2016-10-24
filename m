From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve memory consumption of overriding functions
Date: Mon, 24 Oct 2016 15:54:07 +0000
Message-ID: <19815.c255781789@nixpkgs.nixlore.dev>
In-Reply-To: <19815@nixpkgs.nixlore.dev>
References: <19815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19815#issuecomment-255781789
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my understanding, this only affects `override`, as `overrideDerivation` acts only on the resulting `derivation`, and [`overrideAttrs`](https://github.com/NixOS/nixpkgs/pull/18660) re-calls `mkDerivation` (which is used often/good to keep cached in memory), but neither by themselves keep a reference to the original function.
