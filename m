From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Sun, 27 Mar 2016 18:35:09 +0000
Message-ID: <10851.c202118228@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-202118228
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To list the dependencies of a package, we have to rely on some form of introspection, encoded as part of the derivations. ... I now rely on the buildInputs which are exposed by the derivation, but this has the issue of being a sub-set of the [runtime] dependencies.

It is still not clear to me why you approximate the runtime dependencies, instead of reading them from the Nix store. `nix-store -q --references` is a quick database query, and in the hotfix world the old (vulnerable) derivation is guaranteed to be present.
