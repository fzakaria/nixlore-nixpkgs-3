From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "hslib: Function to extract the haskell build inputs of a package.""
Date: Sun, 31 Dec 2017 04:18:34 +0000
Message-ID: <33158.c354584459@nixpkgs.nixlore.dev>
In-Reply-To: <33158@nixpkgs.nixlore.dev>
References: <33158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33158#issuecomment-354584459
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti If its experimental, then we can break it at any point. It's just another implementation that happens to be in the "wrong file". I wouldn't be too surprised if @shlevy was OK with a situation where perhaps you just ensured that nixpkgs at least evals whenever you change it, and he's on the hook for making sure whatever uses he introduces still work semantically. That's not great, but arguably better than what we have now. Longer term, we have some nixpkgs `test.*` derivations now and could whip up a small example/test there.
