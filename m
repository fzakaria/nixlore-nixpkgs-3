From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jupyterhub: Fix running locally
Date: Fri, 29 Mar 2019 17:07:33 +0000
Message-ID: <58542.c478076428@nixpkgs.nixlore.dev>
In-Reply-To: <58542@nixpkgs.nixlore.dev>
References: <58542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58542#issuecomment-478076428
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine Well this PR fixes it, so if this gets merged you don't have to do anything to get it running.

If you want to get it running without this PR, you can use the following overlay, which looks totally ridiculous, but actually is the "proper" way to override stuff like that:
```nix
self: super: {
  python3 = super.python3.override (old: {
    packageOverrides = super.lib.composeExtensions (old.packageOverrides or (pself: psuper: {}))
      (pself: psuper: {
        jupyterhub = psuper.jupyterhub.overrideAttrs (old: {
          propagatedBuildInputs = old.propagatedBuildInputs or [] ++ [
            pself.notebook
          ];
        });
      });
  });
}

```
