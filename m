From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: 0.3.2 -> 0.4.0
Date: Tue, 12 Jun 2018 13:25:58 +0000
Message-ID: <41863.c396588140@nixpkgs.nixlore.dev>
In-Reply-To: <41863@nixpkgs.nixlore.dev>
References: <41863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41863#issuecomment-396588140
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you need to add the `Security` framework for darwin. This must be passed from `top-leve/all-packages.nix` by adding:  `inherit (darwin.apple_sdk.frameworks) Security`,
see other examples in nixpkgs.

Sorry for the iterations, but I don't have access to a Mac either, so we'll have to do this step by step.

The timeout on x86_64-linux shouldn't be a problem if it builds locally.
