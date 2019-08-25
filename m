From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages: Switch to lib.makeScope for `overrideScope` support
Date: Sun, 25 Aug 2019 03:14:40 +0000
Message-ID: <67422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67422
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This change allows previously ~final package sets to be overridden with
overlays , e.g. you can do `pkgs.python.pkgs.overrideScope' (self: super: { ... })`
whereas previously only `pkgs.python.override { packageOverrides =
(self: super: { ... })` was possible.

This therefore also allows packages definitions to transitively override
dependencies. So e.g. if jupyterlab_server requires jsonschema >= 3, but
the rest of the packages should still use jsonschema == 2, you can
define it as such:

```nix
jupyterlab_server = (self.overrideScope' (self: super: {
  jsonschema = self.jsonschema3;
})).callPackage ../development/python-modules/jupyterlab_server { };
```

This applies the overlay to the whole dependency closure, whereas

```nix
jupyterlab_server = callPackage ../development/python-modules/jupyterlab_server {
  jsonschema = self.jsonschema3;
};
```

would only make it apply to jupyterlab_server itself, but not its
dependencies, resulting in build-time errors. To get the desired effect without
this change, this would be needed for this specific case:

```nix
jupyterlab_server = callPackage ../development/python-modules/jupyterlab_server {
  jsonschema = self.jsonschema3;
  notebook = self.notebook.override {
    nbformat = self.nbformat.override {
      jsonschema = self.jsonschema3;
    };
    nbconvert = self.nbconvert.override {
      nbformat = self.nbformat.override {
        jsonschema = self.jsonschema3;
      };
    };
  };
};
```

Ping @FRidh @JonathanReeve @jonringer @veprbl 

###### Things done

- [ ] Tested that all python override strategies still work

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67422
base-commit: 044cc701c23ede96355eb1dc997985b4dfac0372
