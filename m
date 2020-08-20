From: "alexandergall" <alexandergall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env fails in chroot if nix.useSandbox = true
Date: Thu, 20 Aug 2020 20:02:39 +0000
Message-ID: <53576.c677874852@nixpkgs.nixlore.dev>
In-Reply-To: <53576@nixpkgs.nixlore.dev>
References: <53576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53576#issuecomment-677874852
X-GitHub-Login: alexandergall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is not about nested chroots but about calling `clone(2)` with `CLONE_NEWUSER` from within a chroot as explained in the initial post. There is no way around that on Linux but my hope was that maybe it could be considered to accommodate the use case discussed there (or similar ones) in the Nix tool chain (i.e. by avoiding that particular `clone()` under certain circumstances). This doesn't seem to be the case, closing this issue.
