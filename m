From: "AmineChikhaoui" <AmineChikhaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: introduce a patches file in <pkg>/nix-support/
Date: Mon, 17 Jun 2019 17:07:32 +0000
Message-ID: <61974.c502769812@nixpkgs.nixlore.dev>
In-Reply-To: <61974@nixpkgs.nixlore.dev>
References: <61974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61974#issuecomment-502769812
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I don't want to rely on the evaluation/derivations for the context of this PR/problem, I want to be able to login to a server and run a security check with the available store paths whether they're substituted or not.
If I have a certain store path which is used in my current system closure, say `/nix/store/<hash>-openssl` and which was substituted from some binary cache i.e I don't have the derivation that created it; for a security check and given the current assumption that CVEs are patched with certain filenames it would be cool if I can just check the package directory for a file that lists the patched CVEs. That way I don't care how it was created, which nixpkgs channel or whether it's using an overlay/overrideDrv, and I can just check without needing to know the steps to produce the same derivation.

I hope I made myself more clear, let me know if that was your understanding as well.

And yeah the current solution isn't really the best, but it's building on top of what Vulnix now does which in my opinion makes it even more harder to do vulnerabilities scans of live systems by requiring derivations to be available, also relying on derivations won't differentiate build time dependencies from runtime dependencies so you can get false positives when a build time dependency is reported when it's not really used in the final runtime closure. So this approach will make it at least more accurate to avoid false positives.
I'm open to other ideas if that solves the above issues that I have now with the Vulnix behavior :)
