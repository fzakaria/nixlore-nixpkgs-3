From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: SHELL being prepended to makeFlags everytime buildPhase is called
Date: Thu, 27 Sep 2018 16:05:56 +0000
Message-ID: <27533.c425150084@nixpkgs.nixlore.dev>
In-Reply-To: <27533@nixpkgs.nixlore.dev>
References: <27533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27533#issuecomment-425150084
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) If I understand correctly, globally everyone here agrees that abstracting the call to `make` would be a good thing. And @Infinisil has two implementations of such an abstracted call to `make`.

So the only thing missing would be picking one of the two, and then PR'ing it into `staging`.

If there is a need of an opinion in favor of one, I'm personally in favor of the non-indirect-expansion version, because it feels “more pure”: with the indirect-expansion version, the action performed by `makePhase` depends on arguments that are not visibly passed to it. Sure, it's bash, so environment variables will always introduce side effects, but it sounds (to me) legitimate to try reducing them. :)
