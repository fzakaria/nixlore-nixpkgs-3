From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pipelinedb: init at 1.0.0-13
Date: Sat, 13 Apr 2019 11:37:47 +0000
Message-ID: <58441.c482801650@nixpkgs.nixlore.dev>
In-Reply-To: <58441@nixpkgs.nixlore.dev>
References: <58441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58441#issuecomment-482801650
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's interesting - you could always check postgresql package version and conditionally `throw` an "unsupported" string, causing the package to be skipped by hydra, nox et al. But of course there not being any other auto-built `postgresqlPackages` versions, this would leave your package not being auto-built or included in any automatic checks etc.
