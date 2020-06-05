From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible to exclude some package from environment.systemPackages?
Date: Fri, 05 Jun 2020 12:44:00 +0000
Message-ID: <32405.c639458076@nixpkgs.nixlore.dev>
In-Reply-To: <32405@nixpkgs.nixlore.dev>
References: <32405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32405#issuecomment-639458076
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still relevant. I think I have a good idea for how to solve it: Instead of `environment.systemPackages` being a list, we make it an attribute set, let's call it `environment.systemPackageAttrs` to not be confusing. This would be defined like
```nix
{
  options.environment.systemPackageAttrs = mkOption {
    type = attrsOf (nullOr package);
    default = {};
  };

  config.environment.systemPackages =
    attrValues (filterAttrs (n: v: v != null)
    config.environment.systemPackageAttrs);
}
```

With this you can add packages with
```nix
{
  environment.systemPackageAttrs = {
    inherit (pkgs)
      foo
      bar
      baz;
  };
}
```

You can also remove packages with
```nix
{
  environment.systemPackageAttrs.foo = mkForce null;
}
```
