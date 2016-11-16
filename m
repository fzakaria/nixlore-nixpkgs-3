From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.6: darwin compatibility
Date: Wed, 16 Nov 2016 16:39:33 +0000
Message-ID: <20455.c260998496@nixpkgs.nixlore.dev>
In-Reply-To: <20455@nixpkgs.nixlore.dev>
References: <20455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20455#issuecomment-260998496
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@periklis Yes, that script is something like what would be needed to build standalone app bundles using Nix. In addition to the lines you identify, one fun caveat is that the use of `find` in that script is for BSD's `find` (as found on macOS), and needs to be tweaked for Nix use (something like, `sed 's|-perm +0111|-perm /0111|'`). Maybe we could add a variant of that script as a `completeMacApp` attribute to `qt5` itself.
