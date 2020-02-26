From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME module does not request certificate afte rebuild
Date: Wed, 26 Feb 2020 12:46:54 +0000
Message-ID: <81069.c591408408@nixpkgs.nixlore.dev>
In-Reply-To: <81069@nixpkgs.nixlore.dev>
References: <81069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81069#issuecomment-591408408
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse It wouldn't renew on every rebuild: Starting the renew service doesn't do anything if no renew is needed.

I think having the certificate be created when a rebuild is done sounds reasonable. I think it might simply be a matter of adding `wantedBy = [ "multi-user.target" ]` to the acme services.
