From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: change texinfo bootstrap handling; texinfo, bash: simplify expressions
Date: Wed, 25 Apr 2018 02:38:29 +0000
Message-ID: <39457.c384143093@nixpkgs.nixlore.dev>
In-Reply-To: <39457@nixpkgs.nixlore.dev>
References: <39457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39457#issuecomment-384143093
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the older texinfo is a bit too different to be merged with this expression and I didn't want to make `common.nix` complicated.

I agree that merging for the sake of merging is not useful, but then expressions almost coincide and you frequently have to update all of them at once I think it's worth merging them.

> I think overrideAttrs would probably work as well as adding an optional argument to common.nix but

You can also inspect the version in common.nix. E.g.

```
{
  inherit version;
  name = "name-${version}";
  meta = {
    knownVulnerabilities = lib.versionOlder version whatever ["CVE-whatever" ];
  }
}
```

But I do feel that `overrideAttrs` is preferrable for stuff like that, since its very version-specefic.
