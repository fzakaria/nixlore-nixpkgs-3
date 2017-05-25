From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] One way to do other types of services
Date: Thu, 25 May 2017 00:14:47 +0000
Message-ID: <26075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26075
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See #26067. Not quite sure how to expose this, and I'd be tempted to move the service modules out of the `nixos` folder if this catches on.

Here's how I use it:

```nix
(import ./nixos/lib/eval-config.nix {
  modules = [
    {
      services.hologram-server = {
        enable = true;
        awsAccount = "123456";
        awsDefaultRole = "foo";
        ldapBaseDN = "foobar";
        ldapBindDN = "baaz";
        ldapBindPassword = "quuux";
        ldapHost = "zomg";
      };
    }
  ];
}).config.system.build.toplevel-trivial
```

Then just `nix-build` that and you get a runner script that launches your service on any platform supported by the package.

Also, `toplevel-docker` will contain as many `dockerTools`-style containers as your config has docker-flavored services enabled.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26075
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
