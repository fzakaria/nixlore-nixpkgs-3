From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Tue, 16 Aug 2016 15:28:31 +0000
Message-ID: <17749.c240138756@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-240138756
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So couldn't we point `PYTHONHOME` to a call to `buildEnv` on the `propagatedBuildInputs`?

Something (conceptually, cuz I have no idea) along the lines of

``` nix
mkDerivation {
  postInstall = ''
    for bin_file in $out/bin; do
      makeWrapper $bin_file \
        --set PYTHONHOME ${buildEnv {paths = propagatedBuildInputs;}}
  '';
}
```
