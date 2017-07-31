From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS /etc/hosts improvements
Date: Mon, 31 Jul 2017 18:07:51 +0000
Message-ID: <27804.c319149367@nixpkgs.nixlore.dev>
In-Reply-To: <27804@nixpkgs.nixlore.dev>
References: <27804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27804#issuecomment-319149367
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: The main point here is to improve on mergability of the options defined in `networking.hosts`, because right now if you want to distinguish between the canonical host name and aliases, you have to use `mkBefore` to force a particular canonical hostname.

So let's say you have the following definition:

```nix
{
  networking.hosts."1.2.3.4" = [ "foo" "bar" ];
}
```

This leads to the canonical hostname `foo` and the alias `bar`. Now let's say you want to set the canonical host name to `xyz` and still keep aliases defined somewhere else, you could do something like this:

```nix
{ lib, ... }: {
  networking.hosts."1.2.3.4" = lib.mkBefore [ "xyz" ];
}
```

Now we have `1.2.3.4 xyz foo bar`, but we'd need to use `mkOrder 400` if we want to have another canonical hostname. If we want to replace the canonical name it gets even worse and we can only `mkForce` the whole definition.
