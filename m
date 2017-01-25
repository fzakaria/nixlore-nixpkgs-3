From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: add asOf helper
Date: Wed, 25 Jan 2017 03:26:23 +0000
Message-ID: <22058.c275009417@nixpkgs.nixlore.dev>
In-Reply-To: <22058@nixpkgs.nixlore.dev>
References: <22058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22058#issuecomment-275009417
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I thought it was sort of cute to write `pkgs.asOf { rev = "12345"; ... }` 😄 Would you accept it with a better name? There doesn't seem to be much of a downside to adding something like this, to me, but having a name that people can agree on would also be nice.

The idea would be to be able to say, in my configuration.nix, `services.postgresql.package = (pkgs.asOf { rev = "12345"; ... }).postgresql`. Basically just gives me a simple and succinct way to reach into nixpkgs history and mix and match versions of nixpkgs, sometimes even in the same configuration. Sometimes I need a fix for one thing but then another unrelated thing gets upgraded in the same channel and that breaks something else.

I know that `fetchTarball` can do this in the unreleased version, but what's so bad about this one for the use case I describe above?
