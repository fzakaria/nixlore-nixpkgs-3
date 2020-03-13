From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Fri, 13 Mar 2020 17:54:23 +0000
Message-ID: <80447.c598843808@nixpkgs.nixlore.dev>
In-Reply-To: <80447@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#issuecomment-598843808
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just had a short chat with @aanderse this afternoon about this where we both agreed that it's the best solution for now to drop the database configuration since Nix lacks proper safety measures for application-state handling.

Additionally, if we add an idempotent setup later, it shouldn't be too complicated to add this to the `matrix-synapse` module IMHO.

@GrahamcOfBorg test matrix-synapse

@grahamc after several discussions I decided that it's best for now to drop the database configuration for now. I should also mention that I fully agree with your concerns after thinking a little bit more about this :) 

@fpletz and I think that we should merge (and backport) this soon though since this fixes an actual security issue of `matrix-synapse`.
