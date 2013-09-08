From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: append paths from PYTHON<VERSION>PATH env var to sys.path
Date: Sun, 08 Sep 2013 18:56:51 +0000
Message-ID: <792.c24026886@nixpkgs.nixlore.dev>
In-Reply-To: <792@nixpkgs.nixlore.dev>
References: <792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/792#issuecomment-24026886
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't say myEnvFun is for short lived environments, although nix-shell (formerly nix-build --run-env) is, so it's worth mentioning too. myEnvFun gives you persistent environments which you can activate as you need, whereas nix-shell instantiates the environment and then drops you into it. I don't think you can activate the environment without evaluating the expression, which may result in a different environment compared to the last time you ran it. With myEnvFun you know that it will only change when you explicitly update it ... just in case that wasn't clear.

Of course, you can also install a myEnvFun environment into the system profile or user profile if you wish, or use a separate profile altogether.
