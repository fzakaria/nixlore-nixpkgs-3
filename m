From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elasticsearch lack environment variables
Date: Sun, 17 Apr 2016 17:20:17 +0000
Message-ID: <14667.c211062344@nixpkgs.nixlore.dev>
In-Reply-To: <14667@nixpkgs.nixlore.dev>
References: <14667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14667#issuecomment-211062344
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how to fix this, because it is a problem of just installing the Elasticsearch executables but not setting up the Elasticsearch service. ES_HOME needs to point to a data directory. Since Nix only manages /nix/store and the module system used on NixOS is what configures the services and /var directories, I'm not sure how to resolve your problem.

I believe the responsibility sits in your default.nix or shell.nix or whatever to set `ES_HOME` to where you want it.

Does that make sense? Am I wrong about the Nix / NixOS split?
