From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matplotlib: declare missing runtime packages
Date: Sat, 19 Mar 2016 22:38:05 +0000
Message-ID: <13939.c198801521@nixpkgs.nixlore.dev>
In-Reply-To: <13939@nixpkgs.nixlore.dev>
References: <13939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13939#issuecomment-198801521
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think installing python packages using nix-env should be allowed. Not for use in development environments but more for cases where you use ipython and such software running as services. I don't have to restart the server when adding/removing packages. Privileged users that have access to that profile can manipulate it. Possibility to use NixOS service idiomatically (no rebuilds). A process started by a NixOS service can be different, like CPU quota and priority for processes can be set. And you have the possibility to setup the environment imperatively.

What do you think about setting propagatedUserEnvPackages = propagatedBuildInputs (unless propagatedUserEnvPackages already defined) for python modules? This is the way perl works in nix.
