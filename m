From: "Raikiri" <Raikiri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: suggest checking options for declarative package mgmt
Date: Tue, 12 Apr 2022 00:59:31 +0000
Message-ID: <77960.c1095754058@nixpkgs.nixlore.dev>
In-Reply-To: <77960@nixpkgs.nixlore.dev>
References: <77960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77960#issuecomment-1095754058
X-GitHub-Login: Raikiri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I read the current note is like this: "Some packages are hard to install and you will fail if you attempt to follow the guide above. So in order to install them, you'll need to play with their options by following this other guide".

The wording is very unclear that "options" actually refers to an altogether different way of installing software (via modules) and it does not mention that the same package can be often installed as a package or as a module (that does the same thing + configuration) and that in fact modules should be preferred (?) when possible. 

I'm not knowledgeable enough about the system to suggest how it should be worded, so I'm only reporting from a user's point of view, but in my opinion the way it should be formatted is something like this:

In addition to installing packages by adding them to the list of system packages, some of them can be installed using a mechanism of options/modules:
`programs.steam.enable=true;`
This way should be preferred when available because in addition to installing packages it also configures the environment, here's how you search for packages that are available via modules and here's a link of where to read on more things that are available via options.

It's even more confusing that there's more ways to install software into the user's environment and it's very unclear for a new user which way is supposed to be used and why, it really needs examples with code and typical usecases as well as best practices in my opinon.

TL;DR: currently it's very unclear that "options" actually refers to an alternative (and actually preferred) way of installing software.
