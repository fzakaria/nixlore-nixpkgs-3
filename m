From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rake: associated Gem is not exposed
Date: Thu, 30 Jan 2020 21:45:38 +0000
Message-ID: <78900.c580475216@nixpkgs.nixlore.dev>
In-Reply-To: <78900@nixpkgs.nixlore.dev>
References: <78900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78900#issuecomment-580475216
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two are mutually exclusive, the `ruby.devEnv` is meant to be used with `bundlerEnv`, which you'll need to combine with a `gemset.nix` generated from Bundix.
You cannot have two `ruby` executables be used in your environment at the same time easily.
