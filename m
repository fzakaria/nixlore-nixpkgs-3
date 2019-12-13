From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix haskell-src-meta patch URI
Date: Fri, 13 Dec 2019 10:41:46 +0000
Message-ID: <75594.c565393034@nixpkgs.nixlore.dev>
In-Reply-To: <75594@nixpkgs.nixlore.dev>
References: <75594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75594#issuecomment-565393034
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dfordivam The reason these patches are using `/master/` instead of an actual commit to the patch file is so that we can easily(?) figure out when the patch is no longer needed.

When an updated version of the upstream package is released to Hackage, then the patch gets deleted from `head.hackage`.

This is a sign for us to drop the patch.

-------------------------------------------------------------------

In this case, it appears that a new release of `haskell-src-meta` has been made that supports ghc-8.8.1, so we no longer need this patch.

Can you update this PR to just drop the patch?
