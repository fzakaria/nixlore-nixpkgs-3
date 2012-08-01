From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build --run-env broken?
Date: Wed, 01 Aug 2012 14:02:36 +0000
Message-ID: <79.c7428083@nixpkgs.nixlore.dev>
In-Reply-To: <79@nixpkgs.nixlore.dev>
References: <79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79#issuecomment-7428083
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce:
```
[eelco@mandark:~/Dev/nixpkgs]$ nix-build --run-env '<nixpkgs>' -A gimp
warning: you did not specify `--add-root'; the result might be removed by the garbage collector

[eelco@mandark:~/Dev/nixpkgs]$ echo $buildNativeInputs 
/nix/store/w6bwp1sq5w24n3vnmx0yifiqdq696fyf-pkg-config-0.23 /nix/store/xcbxj8qn1chi7ly5wfhmw02fch3dw7hi-gtk+-2.24.10 ...
```
