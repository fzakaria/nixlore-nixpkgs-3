From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build-support: Added makeSymlinks function
Date: Tue, 18 Feb 2014 08:56:54 +0000
Message-ID: <1772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1772
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have refractored things a little bit. We need a function that would symlink
a bunch of files (ex. created with writeText) to a folder. What `environemnt.etc`
uses looks like a fit, because it has really nice syntax where you can specify
`source`, `target` and `mode` so i generalize its functionality. I also added
support for providing only derivation in a list of files to symlink
where name is used as a `target` (usefull in a case if you use `writeText`).

Just as an example, this allows me to do something like:

```
  configDir = pkgs.makeSymlinks {
    name = "elasticsearch-config";
    files = [
      (pkgs.writeText "elasticsearch.yml" esConfig)
      (pkgs.writeText "logging.yml" cfg.logging)
    ];
  };
```

I don't know what is the best way to generalize this please advise or
propose a better soution. I need this to make a bunch of nixos modules
more pure. I will add documentation if you consider this as correct solution

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1772
base-commit: 68d8f67c0418702ec013bafa4f5d4227a677cf96
