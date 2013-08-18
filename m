From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: append paths from PYTHON<VERSION>PATH env var to sys.path
Date: Sun, 18 Aug 2013 17:32:51 +0000
Message-ID: <792.c22835029@nixpkgs.nixlore.dev>
In-Reply-To: <792@nixpkgs.nixlore.dev>
References: <792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/792#issuecomment-22835029
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric, @chaoflow: What are your opinions about this now?

Maybe I should explain again that this pull is all about giving python user the choice of what scope the modules he installs should have.

For ordinary, native executable programs, users can choose whether to have them available globally, in a user profile or in a custom myEnv. But for python, currently, there is only the option of using myEnv (AFAIK). With this pull users can choose to also make some modules available globally, or in a user profile.

This is just extending the flexible package scoping that Nix provides over to python. IMHO, it is not "impure".
