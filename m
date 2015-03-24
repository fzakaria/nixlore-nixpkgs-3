From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildPythonPackage` does not seem to propagate inputs passed via directory
Date: Tue, 24 Mar 2015 19:27:54 +0000
Message-ID: <6955.c85658961@nixpkgs.nixlore.dev>
In-Reply-To: <6955@nixpkgs.nixlore.dev>
References: <6955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6955#issuecomment-85658961
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what you mean: in the steps I posted about I was `cd`'d into `foo` before running `nix-shell`. But the main issue is that I can't get the paths from the `foo` package to make their way into the environment when `bar` gets built. Even though `bar/default.nix` references `../foo` in its `buildInputs`, and though doing a `nix-build` in `foo` produces a `lib` folder containing the `foo` module, the path to this folder isn't being added to `PATH` or `PYTHONPATH`.
