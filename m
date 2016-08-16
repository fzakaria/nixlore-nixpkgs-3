From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Tue, 16 Aug 2016 15:48:23 +0000
Message-ID: <17749.c240145015@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-240145015
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh that would be part of `buildPythonPackage`. Since I'm not familiar with `buildEnv`, here's an idea using symlinks in the derivation's `site-packages` folder. There are multiple similar ways to do this but the idea is that there is some folder which contains a package's entire python closure, and we set `PYTHONHOME` to that.

``` nix
postInstall = ''
  # Symlink everything available from the python path to this folder 
  for python_path in $(echo $program_PYTHONPATH | tr : '\n'); do
    for item in $python_path/*; do
      ln -s $item $out/${python.sitePackages}/$(basename $item)
    done
  done

  # Wrap generated binaries
  for bin_file in $out/bin; do
    makeWrapper $bin_file \
      --set PYTHONHOME $out/${python.sitePackages} \
      --prefix PATH : $program_PATH
  done
'';
```
