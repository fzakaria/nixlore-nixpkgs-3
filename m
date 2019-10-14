From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do I access SELinux Python bindings?
Date: Mon, 14 Oct 2019 19:39:16 +0000
Message-ID: <70980.c541878807@nixpkgs.nixlore.dev>
In-Reply-To: <70980@nixpkgs.nixlore.dev>
References: <70980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70980#issuecomment-541878807
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This monstrosity seems to work the best:
```nix
  libselinux = (((toPythonModule pkgs.libselinux).overrideAttrs (super: {
    meta = super.meta // {
      outputsToInstall = [ "py" ];
    };
  })).override {
    enablePython = true;
    inherit python;
  }).py
```
* `toPythonModule` for `buildEnv` (`python.withPackages`) to be able to recognize it as Python module.
* `inherit python` to use the correct Python version.
* `.py` to make `python3.pkgs.libselinux` work.
* Changing `outputsToInstall` does not appear to be necessary but it might still be nice to not pollute the env with the selinux manpage etc.
* Order of operations should not matter, except that `.py` needs to be the last step.

Also `python3.withPackages` does not seem to work with `nix-shell` any more for some reason, so `env $(nix-build -E '(with import <nixpkgs> {}; python3.withPackages (pp: [ (pp.libselinux) ]))')/bin/python3 -c 'import selinux; print(selinux)` or `nix run '(with import <nixpkgs> {}; python3.withPackages (pp: [ pp.libselinux ]))' -c python -c 'import selinux; print(selinux)'` needs to be used instead. That works with the first patch as well.
