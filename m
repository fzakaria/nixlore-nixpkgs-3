From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sat, 20 Jul 2019 18:55:15 +0000
Message-ID: <60788.c513490997@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-513490997
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for the secrets, i don't see any point in having some of the env variables separate from the rest. i think we should just have an `envFile` option, which also solves the issue of the user wanting to specify things that aren't configurable in this module. however, we still need the domain name for configuring nginx if > we still want to do that. i suppose we can keep the domain as a configuration option in the module, but we have to decide whether that will set the domain for mastodon or just nginx.

I disagree about the env file: The env file contains all configuration options. Managing those configuration options is the purpose of the module after all. Managing those values in nix makes setting and overriding options much easier.
For the env file not always being regenerated, this can be solved by documentation or maybe we can adjust the systemd units to regenerate the configuration on every start of the mastodon service.
