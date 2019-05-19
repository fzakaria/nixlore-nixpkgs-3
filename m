From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mxisd: 1.2.0 -> 1.4.3
Date: Sun, 19 May 2019 10:56:08 +0000
Message-ID: <59401.c493746888@nixpkgs.nixlore.dev>
In-Reply-To: <59401@nixpkgs.nixlore.dev>
References: <59401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59401#issuecomment-493746888
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse
At some point mxisd required the config to be named `application.yaml`. Pointing it to the `/nix/store` path produced by `writeText` did not work because of the filename like `hash-something-application.yaml`.

That's why I opted for simply copying the config to the work directory. I used `chmod 444` to prevent mutation.

So it was done because of the configuration requirements of mxisd < 1.3, not because it mutates the config file during runtime.
I don't expect / didn't run into any upgrade issues because of that.

If an existing config has something in `extraConfig` however, this might need to be adjusted as config format changed slightly. It's no longer some yaml-inspired format but standard-yaml.

More on that: https://github.com/kamax-matrix/mxisd/wiki/Upgrade-Notes#v130
