From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak Tensorflow Haskell bindings #2
Date: Fri, 17 Apr 2020 14:30:15 +0000
Message-ID: <85433.c615276947@nixpkgs.nixlore.dev>
In-Reply-To: <85433@nixpkgs.nixlore.dev>
References: <85433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85433#issuecomment-615276947
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm testing this with the following command line:

```console
$ nix-build -A haskellPackages.tensorflow-ops -A haskellPackages.tensorflow-opgen -A haskellPackages.tensorflow-mnist-input-data -A haskellPackages.tensorflow-mnist -A haskellPackages.tensorflow-logging -A haskellPackages.tensorflow-core-ops -A haskellPackages.tensorflow -A haskellPackages.tensorflow-proto --arg config '{allowBroken=true;}'
```
