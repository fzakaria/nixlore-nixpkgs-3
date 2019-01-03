From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: assert whether `name` or (`pname` and `version`) are given
Date: Thu, 03 Jan 2019 17:21:03 +0000
Message-ID: <53327.c451213680@nixpkgs.nixlore.dev>
In-Reply-To: <53327@nixpkgs.nixlore.dev>
References: <53327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53327#issuecomment-451213680
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The assertion that you added breaks a derivation that will be pruned later (hence never evaluated): it forces the evaluation of its `name` argument.

Can that assertion trigger only when the `mkDerivation` is forced?
