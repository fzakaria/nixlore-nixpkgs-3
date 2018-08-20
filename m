From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Mon, 20 Aug 2018 20:48:12 +0000
Message-ID: <44086.c414457972@nixpkgs.nixlore.dev>
In-Reply-To: <44086@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#issuecomment-414457972
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Back from vacation, please excuse the delay!

@dotlambda, done.

@jfrankenau, I've added a service module, but there are a few open issues:
- The web interface (`paperless-server`) runs on the Django dev server. Should I use a proper web server like nginx or Apache?
- By default, the services run with user `nobody`. Should I add a dedicated `paperless` user (via `ids.nix`)?
- In a service preStart script im using `${pkgs.libuuid}/bin/runuser` to run a cmd as the unprivileged user. Is there better, canonical way to do this? `su` is unavailable in the script env.

I'm using [this script](https://gist.github.com/erikarvstedt/d37ba23e336fbcf30f54daafde3085ed) for testing the service.
[Run this](https://gist.github.com/erikarvstedt/56df979df9cabcf714cfcb5e0dc71d0c) for a quick demo.
