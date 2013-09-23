From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add a few python packages
Date: Mon, 23 Sep 2013 08:27:15 +0000
Message-ID: <994.c24905045@nixpkgs.nixlore.dev>
In-Reply-To: <994@nixpkgs.nixlore.dev>
References: <994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/994#issuecomment-24905045
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas This are pretty **basic libraries** and i want to maintain them by hand. I had to put some effort to make all tests run as they should and **i want to keep them here**, really.

I will be making **celery and sentry package and i will use pipy2nix, but i have one fear before using it**. No it's not the tests, let's put that asside if you version pick packages mostly you should not have problems if you don't run tests right? and i will disable tests for now until you find some more automatic solution to get testing dependecies.

The problem is that if for example i have django package, that supposedly depends on some pacakage x and i have sentry package that depends on django, where should i override package x. Can i do this in django or i have to do in both? If i can do only in django(so **inheritance works**), pipy2nix and its syntax is future proven to work and i have no more fears and i will be happy to use pipy2nix.

Besides that, i don't think that solution of generating python stuff is a way to go. But if generator works for some set of packages, let it be, i'm fine with that. Still currently i see pipy2nix only for bigger projects like plone, sentry,... The best would be to have tool that would help maintainer to patch original python-pacakges and this would be completly possible. We could write augeas rules that would modify nix syntax directly, for start you could use just regex expressions and it would work just fine for most packages.
