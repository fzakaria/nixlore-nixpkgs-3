From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fetch-builder.sh fails if package doesn't contain Cargo.lock
Date: Fri, 05 Jun 2015 15:52:08 +0000
Message-ID: <8186.c109338852@nixpkgs.nixlore.dev>
In-Reply-To: <8186@nixpkgs.nixlore.dev>
References: <8186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8186#issuecomment-109338852
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, if upstream refuses to include `Cargo.lock`, we can always generate the file ourselves and add it to `nixpkgs`, and then copy it into the output of `src` attribute.

Or even simpler, we could just create a patch that simply creates `Cargo.lock`, and then just apply it to the sources like any other patch. However, this may need further changes to `buildRustPackage`, to make sure that it applies all patches before downloading dependencies (probably we just need to add `patchPhase` to the list of phases in `fetchcargo.nix`).
