From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document usage and purpose of (propagated)nativeBuildInputs in nixpkgs manual
Date: Thu, 09 Mar 2017 08:16:43 +0000
Message-ID: <1915.c285284443@nixpkgs.nixlore.dev>
In-Reply-To: <1915@nixpkgs.nixlore.dev>
References: <1915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1915#issuecomment-285284443
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to get some clarification on `nativeBuildInputs` and this seems to be the best thread to ask about:
How about the `checkPhase` during cross-compilation. If my package needs python only for the `checkPhase`, does python belong into `nativeBuildInputs` or `buildInputs`? @fpletz and @ndowens made the point that if it's build time only, then it should go to `nativeBuildInputs`. However in a cross-compilation setting the checkPhase would probably run on the target machine, so I would currently prefer `buildInputs`.
