From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: 3.5.1 -> 3.5.2
Date: Fri, 06 Apr 2018 20:58:01 +0000
Message-ID: <38508.c379376204@nixpkgs.nixlore.dev>
In-Reply-To: <38508@nixpkgs.nixlore.dev>
References: <38508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38508#issuecomment-379376204
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm not mistaken, `platformio` is not intended to be used as a python module, i.e. `import platformio`. Since it doesn't work with `click>=6`, it will fail to build as soon as #38483 is merged. Also see https://github.com/platformio/platformio-core/issues/349.
Therefore, I suggest moving `platformio` out of `pythonPackages` into a file called `pkgs/development/arduino/platformio/core.nix` (because the GitHub repo is called [platformio-core](https://github.com/platformio/platformio-core)). We can then pin the `click` version such as it is done e.g. [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/home-assistant/appdaemon.nix).
