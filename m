From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Override core packages in ghc
Date: Wed, 27 Aug 2014 18:27:19 +0000
Message-ID: <3822.c53618411@nixpkgs.nixlore.dev>
In-Reply-To: <3822@nixpkgs.nixlore.dev>
References: <3822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3822#issuecomment-53618411
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I don't think there's any way to fix this -- unless you consider setting `strictConfigurePhase = false` a fix. The two libraries depend on different versions of transformers, so it's dangerous to link them into the same binary. The only safe way to remedy that issue would be to build a version of `ghc` that has a more up-to-date `transformers` library built-in. Doing that isn't difficult, I suppose, but it's no longer a normal `ghc`.
