From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenJDK cannot be installed because of strange file collision
Date: Fri, 17 Jan 2014 11:17:47 +0000
Message-ID: <1535.c32597876@nixpkgs.nixlore.dev>
In-Reply-To: <1535@nixpkgs.nixlore.dev>
References: <1535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1535#issuecomment-32597876
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vladimír Čunát notifications@github.com writes:

> That's a multiple-output problem. The derivation creates two of them,
> both containing the file. When installing into user profiles,
> currently the semantics is that **all** outputs are installed, so this
> creates the collision.

What's the reason for these semantics?
I would expect only 'out' to get installed by default.

> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/1535#issuecomment-32597727
