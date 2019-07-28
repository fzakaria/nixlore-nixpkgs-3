From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python script packaged with (python3.withPackages ...) as build input not working on Darwin (shebang issue?)
Date: Sun, 28 Jul 2019 08:19:37 +0000
Message-ID: <65351.c515742964@nixpkgs.nixlore.dev>
In-Reply-To: <65351@nixpkgs.nixlore.dev>
References: <65351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65351#issuecomment-515742964
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does `#!/nix/store/jhbikg6nir868g3wfypi7vppn5mbjhp5-python3-3.7.4-env/bin/python` look? It should be a wrapper. Maybe it is generated incorrectly?.

```
#! /nix/store/bbw1rwzgb43dda7gw9qjxbbpzb847n4z-bash-4.4-p23/bin/bash -e
export PYTHONHOME='/nix/store/jhbikg6nir868g3wfypi7vppn5mbjhp5-python3-3.7.4-env'
export PYTHONNOUSERSITE='true'
exec "/nix/store/8r52cdbn9g3sl9pz8vm4xcf7rhrqjqin-python3-3.7.4/bin/python"  "${extraFlagsArray[@]}" "$@"
```
