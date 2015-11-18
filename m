From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Wed, 18 Nov 2015 18:24:27 +0000
Message-ID: <10851.c157810622@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-157810622
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib` is let-bound in `all-packages.nix`, but since it is also `inherit`ed in the body of the function this could be made more concise by doing just `lib  = import ../lib;`. Since `with pkgs;` comes after the let-binding of `lib`, either way were a user to override lib that would take priority.
