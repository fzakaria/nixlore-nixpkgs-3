From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: Add optional LDAP support, allow changing package in service
Date: Wed, 07 Jun 2017 09:02:53 +0000
Message-ID: <26420.c306735381@nixpkgs.nixlore.dev>
In-Reply-To: <26420@nixpkgs.nixlore.dev>
References: <26420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26420#issuecomment-306735381
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, for reference, `peti` suggests using something like 

```
  nixpkgs.config.packageOverrides = pkgs: { postfix = pkgs.postfix.override { withPgSQL = true; }; };
```

I'm not against it, but I feel like it's inconsistent with the way a lot of services are packaged (From those I use, nginx, redis and xonsh have a `package` attribute, and a bunch of other package have it too). IMO, we should either mandate every service to have the `package` attribute, or remove all the existing one, and have an officially mandated way to replace the package used by a service.
