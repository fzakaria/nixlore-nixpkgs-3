From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/less: add configuration assertions
Date: Mon, 15 Apr 2019 03:17:10 +0000
Message-ID: <59517.c483094038@nixpkgs.nixlore.dev>
In-Reply-To: <59517@nixpkgs.nixlore.dev>
References: <59517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59517#issuecomment-483094038
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like this idea for multiple reasons:
- When a different nixpkgs module sets e.g. `envVariables`, and the user wants to override the `configFile`, you can't do this with this change, as you don't have control over that module to unset `envVariables`.
- We have many more options in NixOS already that "silently" defuse other options, but that's just how the module system works with priorities. You provide some special options that write a config file in a special way, but you also allow `configFile` if you want to override everything. To me it's clear that such `configFile` options override other options, and when we put this in the option description, it's even clearer.
- These assertions are very bulky and written manually. I don't want to see this all over NixOS modules just for a tiny advantage (which might not even be an advantage, see point 1)
