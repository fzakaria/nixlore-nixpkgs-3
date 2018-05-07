From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpgme-1.11.1 - does not provide gpgme.h header file
Date: Mon, 07 May 2018 20:44:25 +0000
Message-ID: <40039.c387200398@nixpkgs.nixlore.dev>
In-Reply-To: <40039@nixpkgs.nixlore.dev>
References: <40039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40039#issuecomment-387200398
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any kind of tool to pull in the deps that Nixpkgs would with buildInputs? I think ```findInputs``` does this but it would be nice to avoid having a script. Something like this:

```
  STACK_IN_NIX_EXTRA_ARGS =
    concatMap (pkg: ["--extra-lib-dirs=${getLib pkg}/lib"
                     "--extra-include-dirs=${getDev pkg}/include"]) (findAllInputs buildInputs) ++
    extraArgs;
```

where findAllInputs includes propagated dependencies.
