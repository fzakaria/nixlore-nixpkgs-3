From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: missing sensor.mqtt in component-packages.nix
Date: Sun, 24 Feb 2019 22:15:37 +0000
Message-ID: <55958.c466823046@nixpkgs.nixlore.dev>
In-Reply-To: <55958@nixpkgs.nixlore.dev>
References: <55958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55958#issuecomment-466823046
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the first option comes close to the best one. However, please don't use `extraPackages` for that but directly add the packages to `propagatedBuildInputs`. Maybe we could also add a few lines to `parse-requirements.py` to add a list of all packages to `component-packages.nix` so that we don't go through all components to generate that list.
