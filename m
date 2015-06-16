From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] added drive package
Date: Tue, 16 Jun 2015 20:58:49 +0000
Message-ID: <8350.c112568208@nixpkgs.nixlore.dev>
In-Reply-To: <8350@nixpkgs.nixlore.dev>
References: <8350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8350#issuecomment-112568208
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made `drive` buildable with `buildGoPackage`.
e5d9bd2 is the commit from #8362, which fixes `grpc`.
216f29b adds the package with `buildGoPackage` and adds the dependencies to `goPackages`.
After these commits `drive` will not yet build. I got a strange permission denied problem related `oauth2`: permission denied upon installing through go. I fixed this issue by using `propagatedBuildInputs` instead of `extraSrcs`. I'm not 100% sure this is the right way to go, but it seemed cleaner. This is commit 67cad28. Please let me know if there is a better solution.

If this seems like good changes, I'll wait for #8362 to be merged and remove e5d9bd2 from this PR before this is ready to merge.
