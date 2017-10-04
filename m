From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically generate LUA_PATH
Date: Wed, 04 Oct 2017 14:44:06 +0000
Message-ID: <29957.c334178919@nixpkgs.nixlore.dev>
In-Reply-To: <29957@nixpkgs.nixlore.dev>
References: <29957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29957#issuecomment-334178919
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've taken the withPackages approach and it seems to work. I will push a clean PR when I feel more confident. What I still don't understand (and this explains why I missed it) is python's wrapper.nix:
`{ buildEnv, pythonPackages }: f: let packages = f pythonPackages; in buildEnv.override { extraLibs = packages; }" (python wrapper.nix); `
it is imported as `withPackages = import .../wrapper.nix`. so withPackages is a function that takes one parameter and returns an enviroment . I don't get the "f pythonPackages". I believe that f is in general a list (python36.withPackages( [list]) but here it is applied to pythonPackages that is a set (not too sure about that) ? 
Thanks for all the help. I think I can now manage on my own xD
