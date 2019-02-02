From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sat, 02 Feb 2019 14:52:36 +0000
Message-ID: <54306.c459971073@nixpkgs.nixlore.dev>
In-Reply-To: <54306@nixpkgs.nixlore.dev>
References: <54306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54306#issuecomment-459971073
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there some best practice around this?

I think none is needed as using `python.pkgs.pkgconfig` instead of `pkgs.pkgconfig` will lead to a build failure in the future.
The only thing we should be worried about is adding an attribute to `python.pkgs` that already exists in top-level `pkgs`.
