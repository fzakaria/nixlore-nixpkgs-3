From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recommend buildGoPackage instead of buildGoModule in the nixpkgs manual
Date: Mon, 04 May 2020 13:58:53 +0000
Message-ID: <84826.c623480943@nixpkgs.nixlore.dev>
In-Reply-To: <84826@nixpkgs.nixlore.dev>
References: <84826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84826#issuecomment-623480943
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is trading potential bugs for potential security issues, which is a massive problem with these lock formats.

We've talked about this before in https://github.com/NixOS/nixpkgs/pull/76646#issuecomment-570001476 and I'm still of the opinion that they are good because we can package things _correctly_.
That doesn't mean we need to use the upstream lock-files.

We could add a generic "re-locking" `passthru` attribute that https://github.com/ryantm/nixpkgs-update (or some other update mechanism) is aware of so it knows how to re-lock a dependency graph.
Correctness is an important factor to consider.
