From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Export buildRPackage
Date: Wed, 13 Mar 2019 14:17:22 +0000
Message-ID: <44290.c472440209@nixpkgs.nixlore.dev>
In-Reply-To: <44290@nixpkgs.nixlore.dev>
References: <44290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44290#issuecomment-472440209
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the next one finding this issue and wondering how to actually *use* the now exported `buildRPackages`, this nix code exemplarily shows how to install the patchwork package directly from github sourcess:

```nix
(pkgs.rWrapper.override {
  packages = with pkgs.rPackages; let
    patchwork = buildRPackage {
      name = "patchwork";
      src = pkgs.fetchFromGitHub {
        owner = "thomasp85";
        repo = "patchwork";
        rev = "fd7958bae3e7a1e30237c751952e412a0a1d1242";
        sha256 = "00fq520xwy1ysg4k8x48x9b0yy9wyi8y8zj6dvxjg4bwx0yyp6s4";
      };
      propagatedBuildInputs = [ ggplot2 ];
      nativeBuildInputs = [ ggplot2 ];
    };
  in [
    ggplot2
    patchwork
  ];
})
```
(not sure about `propagatedBuildInputs` / `nativeBuildInputs`, thas is copied from https://github.com/NixOS/nixpkgs/blob/7fcfbcdbc9646c74ee8e5da766217bbd56612d5b/pkgs/development/r-modules/default.nix#L33)
