From: "pashashocky" <pashashocky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.transformers: init at 2.2.1
Date: Sat, 07 Dec 2019 01:23:25 +0000
Message-ID: <75106.rc355088658@nixpkgs.nixlore.dev>
In-Reply-To: <75106.rc355039560@nixpkgs.nixlore.dev>
References: <75106@nixpkgs.nixlore.dev> <75106.rc355039560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75106#discussion_r355088658
X-GitHub-Login: pashashocky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sentencepiece/default.nix b/pkgs/development/python-modules/sentencepiece/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +  pname = "sentencepiece";
> +  inherit (sentencepiece) version src meta;
> +
> +  postPatch = ''
> +    cd python
> +  '';
> +  buildInputs = [ sentencepiece ];
> +  nativeBuildInputs = [ pkgconfig ];

It doesn't seem to recognize "${sourceRoot}/python":
```
error: while evaluating the attribute 'buildInputs' of the derivation 'nix-shell' at /home/pash/nixpkgs/pkgs/build-support/mkshell/default.nix:28:3:
while evaluating the attribute 'passAsFile' of the derivation 'python3-3.7.5-env' at /home/pash/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating 'requiredPythonModules' at /home/pash/nixpkgs/pkgs/top-level/python-packages.nix:64:27, called from /home/pash/nixpkgs/pkgs/development/interpreters/python/wrapper.nix:15:13:
while evaluating 'unique' at /home/pash/nixpkgs/lib/lists.nix:643:12, called from /home/pash/nixpkgs/pkgs/top-level/python-packages.nix:66:6:
while evaluating 'requiredPythonModules' at /home/pash/nixpkgs/pkgs/top-level/python-packages.nix:64:27, called from /home/pash/nixpkgs/pkgs/top-level/python-packages.nix:82:33:
while evaluating 'unique' at /home/pash/nixpkgs/lib/lists.nix:643:12, called from /home/pash/nixpkgs/pkgs/top-level/python-packages.nix:66:6:
while evaluating 'unique' at /home/pash/nixpkgs/lib/lists.nix:643:12, called from /home/pash/nixpkgs/lib/lists.nix:649:17:
while evaluating anonymous function at /home/pash/nixpkgs/lib/lists.nix:152:16, called from undefined position:
while evaluating the attribute 'out.outPath' at /home/pash/nixpkgs/lib/customisation.nix:151:13:
while evaluating the attribute 'sourceRoot' of the derivation 'python3.7-sentencepiece-0.1.84' at /home/pash/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:102:3:
infinite recursion encountered, at /home/pash/nixpkgs/pkgs/development/python-modules/sentencepiece/default.nix:14:19
```

looking into it
