From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: remove deprecated extraSubservices option
Date: Sun, 20 Oct 2019 17:38:43 +0000
Message-ID: <71067.c544273998@nixpkgs.nixlore.dev>
In-Reply-To: <71067@nixpkgs.nixlore.dev>
References: <71067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71067#issuecomment-544273998
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @Infinisil.

> Could removing this option be a problem for people because they defined their own services with it?

Yes.

> What should they use instead in that case?

They should create a NixOS module, or manage their web applications imperatively like they would on any other distribution. Fortunately migration to imperative management is very straight forward. The `subservices` functionality is seriously lacking and users aren't any worse off simply managing their web applications imperatively.
