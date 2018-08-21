From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Tue, 21 Aug 2018 13:53:41 +0000
Message-ID: <43795.c414681906@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-414681906
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All-static nixpkgs isn't viable because a metric ton of packages won't support static-only linkage.

@dezgeg Would static-_only_ be required? For me, "all-static nixpkgs" means "libraries provide .a files and executables are statically linked"; if some packages also supply `.so` files because their build systems don't allow us to turn that off, that seems acceptable to me (sure it bumps closure size unnecessarily a bit but perhaps that can be come by by just deleting the unnecessary files manually?).

> Instead, we can just have an official static overlay that knows all of the individual package flags.

@matthewbauer From what I've seen so far, that seems quite reasonable and achievable. Even easier if most/many individual packages can supply a `static ? false` option (as many already do), as even in normal nixpkgs that is sometimes useful to have.
