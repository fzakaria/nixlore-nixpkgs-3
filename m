From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] torch: add expression for Torch7 the machine-learning framework
Date: Wed, 30 Mar 2016 09:17:18 +0000
Message-ID: <13913.c203339842@nixpkgs.nixlore.dev>
In-Reply-To: <13913@nixpkgs.nixlore.dev>
References: <13913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13913#issuecomment-203339842
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding nix-review and sandboxed builds - I didn't try these tools yet, but I think I should find time to learn them. Currently, I switch the system to the version of nixpkgs, containing the torch changes and rebuild it, then install torch-repl to the local user's profile.

Besides that, I have a [fork](https://github.com/grwlf/torch-distro) of torch-distro repo. The fork contains a standalone expression `build3.nix`. It calls <nixpkgs/torch-distro.nix> with src set to `./.` . This approach makes it possible to debug the expression easily.
