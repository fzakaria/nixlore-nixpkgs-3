From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubiks: init at 20070917
Date: Fri, 20 Apr 2018 08:20:19 +0000
Message-ID: <38803.c383021820@nixpkgs.nixlore.dev>
In-Reply-To: <38803@nixpkgs.nixlore.dev>
References: <38803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38803#issuecomment-383021820
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing that might be neat and lessen the maintenance burden would be an automatic importer of these Sage packages. It's common to have things like this for instance "cabal2nix" or "emacs2nix". Perhaps someone wants to try something like "spkg2nix".

I actually do have such an exporter, which is what I started out with. But then I migrated all the packages to system packages one-by-one. The generated packages are not very pretty (because spkgs simply don't have as much information as a nix package, sometimes transitive dependencies are assumed, no difference between build inputs and native build inputs etc.). Also most sage dependencies are already packaged, and re-generating duplicates of those defeats the point of packaging it with system packages.

Edit: For comparison, here is the auto-generated `rubiks.nix` (could be improved a bit of course, but not to the level of hand-written): https://gist.github.com/timokau/dd42ccaf273afdbcbd85de913db8d6f7
