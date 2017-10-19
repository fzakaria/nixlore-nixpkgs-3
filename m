From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Complete build on "wide" public cloud?
Date: Thu, 19 Oct 2017 06:34:27 +0000
Message-ID: <30525.c337812877@nixpkgs.nixlore.dev>
In-Reply-To: <30525@nixpkgs.nixlore.dev>
References: <30525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30525#issuecomment-337812877
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for playing along on the thought experiment.

Yes it seems like a different architecture would be suitable. One machine evaluates a Nix expression to find the set of required derivations, this dependency tree is stored in a common location with the status of each one, and a set of build slaves do "work stealing" to build derivations whose dependencies are done. Right?
