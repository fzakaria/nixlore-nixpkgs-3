From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hyperlinkSource = false` doesn't seem to be working
Date: Mon, 25 Jan 2016 22:40:38 +0000
Message-ID: <12567.c174705185@nixpkgs.nixlore.dev>
In-Reply-To: <12567@nixpkgs.nixlore.dev>
References: <12567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12567#issuecomment-174705185
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wow, I was forgetting about transitive dependencies. Obviously I'd need to disable hyperlinking on those too. For now I'll just make hscolour come from the same pkg set as ghc.

---

Well, to tie everything together, that commit comes from a branch for cross compiling, which I am testing by making ghcjs our first cross compiler, and using nix instead of ghcjs-boot to boot it. If such a thing were to land, then I think it is useful to distinguish between build tools vs other packages---hscolour in the package set would be cross-compiled, `bootPkgs.hascolour` wouldn't be. But yes, without the rest of the changes, just overriding hscolour in the current package set makes sense.
