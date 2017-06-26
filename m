From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin, python: nix-provided pip has trouble building some compiled packages in a virtualenv from within nix-shell
Date: Mon, 26 Jun 2017 17:19:13 +0000
Message-ID: <26876.c311124493@nixpkgs.nixlore.dev>
In-Reply-To: <26876@nixpkgs.nixlore.dev>
References: <26876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26876#issuecomment-311124493
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all I want to say that using `virtualenv` through a `nix-shell` can work but isn't a supported workflow. I'm quite unhappy this part has actually gone into the Nixpkgs manual because there's some other issues with it as well.

Now, back on topic. Sandboxing support has recently changed for Darwin, but since you say you're using 17.03 stable, that means the sandbox is off. But so is it then when building the package with Nix. Maybe `pip` installed some other things along the way?
