From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ensure that we can evaluate the platform attribute of ocaml packages.
Date: Mon, 14 Mar 2016 18:55:30 +0000
Message-ID: <13897.c196470313@nixpkgs.nixlore.dev>
In-Reply-To: <13897@nixpkgs.nixlore.dev>
References: <13897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13897#issuecomment-196470313
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm @vbgl Note that the solution implemented in commit d000bcd  would forward the platform attribute to every ocaml modules, thus making them build on hydra, if we do not forward the `hydraPlatform` too.

So, yes, this will fix my issue, but this would add extra workload to hydra.  As each of these ocaml module will depend on this one package which is not supposed to be build by hydra.
