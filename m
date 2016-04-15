From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: failed to remove 'mnt/nix'
Date: Fri, 15 Apr 2016 14:35:08 +0000
Message-ID: <14710.c210485274@nixpkgs.nixlore.dev>
In-Reply-To: <14710@nixpkgs.nixlore.dev>
References: <14710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14710#issuecomment-210485274
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, so this fails:

``` nix
dockerTools.buildImage {
  name = "example";
  runAsRoot = ''
    #!${stdenv.shell}
    echo "Hello"
  '';

  fromImage = dockerTools.buildImage {
    name = "example";
    contents = cacert;
  };
}
```

But this succeeds:

``` nix
dockerTools.buildImage {
  name = "example";
  runAsRoot = ''
    #!${stdenv.shell}
    echo "Hello"
  '';

  fromImage = dockerTools.buildImage {
    name = "example";
    contents = bash;
  };
}
```

i.e. s/cacert/bash/ somehow changes whether it passes or fails. What's going on?
