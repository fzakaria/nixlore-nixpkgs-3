From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: initialize
Date: Tue, 14 Feb 2017 19:16:36 +0000
Message-ID: <22634.c279806101@nixpkgs.nixlore.dev>
In-Reply-To: <22634@nixpkgs.nixlore.dev>
References: <22634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22634#issuecomment-279806101
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, is the "approved these changes" a new policy for nixpkgs, is it for making hydra build the PR, or is it for some other reason? It's the first time I've seen this in use.

Also, for putting this in a systemd service, as it's only one call to openssl per dh params that were enabled at last generation, I'm thinking it's negligible in time? (`time sh -c 'for i in $(seq 1 100); do openssl dhparam -in /tmp/a -text; done'` takes 0.3s here, and I can't think of anyone with a use case crazy enough to require 100 different DH parameters on the same computer)

(edit: I had failed my `time` test by forgetting to $()-wrap the seq, just fixed the example)
