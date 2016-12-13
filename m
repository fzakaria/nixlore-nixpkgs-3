From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_In_`lib/trivial/makeExtensible*`_allow_extender?= =?utf-8?q?s_to_refer_to_refixer_=E2=80=A6?=
Date: Tue, 13 Dec 2016 16:27:57 +0000
Message-ID: <20927.c266786466@nixpkgs.nixlore.dev>
In-Reply-To: <20927@nixpkgs.nixlore.dev>
References: <20927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20927#issuecomment-266786466
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I honestly think we should get rid of `pkgs.overridePackages`, because the only use of it is to re-evaluate the Nixpkgs fix-point with a different/additional set of `packageOverride`-like.  Currently we have a `path` attribute inside Nixpkgs, and this `path` can be used to re-evaluate Nixpkgs the same way.

Otherwise, we should change `pkgs.overridePackages` to just create a new fix-point instead of re-using the current one.

@FRidh , could you describe your use-case of `pkgs.overridePackages`?
