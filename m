From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fetch-builder.sh fails if package doesn't contain Cargo.lock
Date: Thu, 10 Dec 2015 14:50:30 +0000
Message-ID: <8186.c163646849@nixpkgs.nixlore.dev>
In-Reply-To: <8186@nixpkgs.nixlore.dev>
References: <8186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8186#issuecomment-163646849
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjmackenzie You are getting the error because your derivation is pointing to a git revision that does not contain `Cargo.lock`. You should update the `rev` attribute in the `fetchFromGitHub` derivation from `727ab28fb9f335a16a383e54f3acbbef0cea5b15` to `55464a598d1a2e9efc10dd6eacc21f9fb153c9c7`, the latter being the commit where you added `Cargo.lock` to your repository.

Also, this is unrelated but unless you are having problems, you should be using `rustUnstable` in your derivation instead of `rustUnstableCargoPlatform`. The latter should only be used to build cargo itself (as the comment in `all-packages.nix` alludes to, but not very clearly).
