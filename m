From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make a configuration management tool based on Nix to manage User Profiles.
Date: Tue, 21 Oct 2014 21:19:16 +0000
Message-ID: <4594.c60000574@nixpkgs.nixlore.dev>
In-Reply-To: <4594@nixpkgs.nixlore.dev>
References: <4594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4594#issuecomment-60000574
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you planning to place all config files from etc to users home, i assume there should be some other folder for etc files.

I do not intend to share a common option declaration between the 2, as it does not make sense the use "environment.etc" for the resource files of the user.

I think that such factorization makes sense once we noticed it in multiple modules, and then we can discuss about a proper name for it.

I do not exclude the fact that we would see emerge a common abstraction layer above NixUP & NixOS, typically for services.  I just prefer to ignore it for the time being and focus on making good bases for NixUP.  The module system gives us a lot of flexibility to build abstractions, so I am not worried about working this way.
