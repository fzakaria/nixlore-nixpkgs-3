From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bring Darwin frameworks and libs into scope in all packages by default
Date: Mon, 30 Oct 2017 00:30:56 +0000
Message-ID: <10653.c340316064@nixpkgs.nixlore.dev>
In-Reply-To: <10653@nixpkgs.nixlore.dev>
References: <10653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10653#issuecomment-340316064
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 would that become the `stdenv.callPackage` on `darwin`? I don’t think (but I could be wrong) moving the `callPackage` call into a conditional would be too popular as a wide-ranging change across nixpkgs. I also still don’t understand how to make `callPackage` customization compositional, so I am reluctant to lean on it.

I’d be happy if we moved `frameworks` directly under `darwin` as a minor concession to usability.

@gilligan I certainly don’t want to be an obstructionist to this effort, so if you have an idea of how something like the `GLUT` framework can avoid conflicts with some other `GLUT` package, I’d be on board.
