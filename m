From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blood: init at 0.0.19
Date: Wed, 23 Dec 2026 11:23:19 +0000
Message-ID: <606197.c7990653649@nixpkgs.nixlore.dev>
In-Reply-To: <606197@nixpkgs.nixlore.dev>
References: <606197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606197#issuecomment-7990653649
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223112319.WcXQ8cHMMvhK4DnTLdyPPOh8ZpVrynQ4_Rj3e5qHwxg@z>

> Blood is early pre-alpha and will change a lot, with no backward compatibility before 1.0. The ownership checker has [known gaps](https://github.com/anomalyco/blood/blob/dev/.github/SECURITY.md#what-blood-does-and-doesnt-protect). The cryptography and TLS are unaudited. Do not use them in production.

I think this was merged prematurely. Is there any package that depends on this? Otherwise I'd propose reverting the init before this hits any stable channels next year. https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package explicitly states:

> We don't want to include projects that are too immature 

and the upstream README confirms that this isn't ready for general use
