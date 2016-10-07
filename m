From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goDeps: support fetchFromGitHub to fetch Go libs
Date: Fri, 07 Oct 2016 08:32:50 +0000
Message-ID: <19311.c252183031@nixpkgs.nixlore.dev>
In-Reply-To: <19311@nixpkgs.nixlore.dev>
References: <19311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19311#issuecomment-252183031
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think that would be useful as a general idea.

There should be a way to say `./fetchSources ./deps.nix` where deps.nix is in the NIXON or JSON format. Then it's easy to build tools that look for upstream releases and update just those files.

I am currently thinking in the same lines related to multi-arch binary releases. There should be a way to say `nix-prefetch-url -A mypackage.src.all` and get the sha of all the archs. Ideally nix-prefetch-url also generates the deps.nix format and then we're gold :)
