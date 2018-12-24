From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Mon, 24 Dec 2018 13:43:11 +0000
Message-ID: <44086.c449735941@nixpkgs.nixlore.dev>
In-Reply-To: <44086@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#issuecomment-449735941
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh, as you noted, Paperless is considered feature-complete but is still maintained to work with current versions of its dependencies. E.g., Paperless switched to Django 2.0 just recently.

Besides that, I'm dedicated to provide NixOS support for the foreseeable future. That means updating Paperless, or, if that's infeasible for whatever reason, adding private versioned module pkgs like in `home-assistant`.

@dotlambda, regarding the service: To make things simpler, I'd like to remove the option `autoSetupDB`, as there's hardly a good reason to disable it.
To justify the `manage` option, I wrote:

> To aid discoverability and to ease scripting: The manage script is also symlinked to dataDir,
> but it's only available when the service has been run at least once – which might be confusing.
> But I'm fine with removing it if you'd recommend it.

What do you think?
