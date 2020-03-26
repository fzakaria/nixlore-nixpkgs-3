From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opendkim: Deprecate configFile in favor of settings option
Date: Thu, 26 Mar 2020 23:22:05 +0000
Message-ID: <82379.c604736513@nixpkgs.nixlore.dev>
In-Reply-To: <82379@nixpkgs.nixlore.dev>
References: <82379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82379#issuecomment-604736513
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse The problem with that is: If `settings` or `configFile` are set by third-party modules (which the user can't control directly), then this assertion prevents the user from using `configFile` or `settings` respectively.

Okay how about this: There *is* a `configFile` option, but the default is specified as `configFile = generatedConfigFile`, *without* `mkDefault`, meaning for users to change it, they have to `mkForce` it (which I'm again taking to mean that one is leaving intended territory, and things may not work because of it). The description could point this out, saying

> If you override this option, `settings` won't apply and can contain incorrect values, which third-party modules may rely on. This is outside of supported territory, prefer using the `settings` option.
