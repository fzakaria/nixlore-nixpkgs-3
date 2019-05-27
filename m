From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbdime: init at 1.0.6
Date: Mon, 27 May 2019 19:29:59 +0000
Message-ID: <61606.c496291180@nixpkgs.nixlore.dev>
In-Reply-To: <61606@nixpkgs.nixlore.dev>
References: <61606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61606#issuecomment-496291180
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get work locally by using `buildPythonApplication` in nbdime and  creating this overlay. Could do something similar for this pull request? That way can have two versions of jsonschema as @teto suggested.

```
(self: super: {
  nbdimeOverrides = python-self: python-super: {
    jsonschema = python-super.callPackage /Computer/packages/jsonschema.nix { };
      };
    pythonNbdime = super.python37.override {packageOverrides = self.nbdimeOverrides;};
  nbdime = super.callPackage /Computer/packages/nbdime.nix { python3Packages = self.pythonNbdime.pkgs; };
  })

```
