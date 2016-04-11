From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Mon, 11 Apr 2016 15:19:28 +0000
Message-ID: <10851.c208398452@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-208398452
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp Sorry missed your response a few days ago. Yeah my plan does unavoidably involve reflecting at eval time whether a derivation is built, and if we want to count available-to-substitute as built (which is distinct from treating substitution as building), that means querying remotes at eval time too.

I see that always building the vanilla pkg and then swapping run-time out runtime deps for unpatched packages as @Mathnerd314 suggested, and what you currently do, avoids the needs for that reflection.

>  If you are unable to predict the outPath ahead of time, you cannot request other computers about the packages that you have already build. On the other hand, if you are able to compute the outPath ahead of time, then you can just pull all the patched packages from another computer.

@shlevy has a patch to Nix that allows import-from-derivation to not hurt substitution like it does today.
