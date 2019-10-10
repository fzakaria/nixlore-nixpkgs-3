From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pySMART_smartx: init at 0.3.10
Date: Thu, 10 Oct 2019 21:55:34 +0000
Message-ID: <70927.c540816349@nixpkgs.nixlore.dev>
In-Reply-To: <70927@nixpkgs.nixlore.dev>
References: <70927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70927#issuecomment-540816349
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two problems:

1. This package seems to implicitly depend on `smartctl` being present in the user's `PATH`. To get it properly bound to its dependencies it'll probably require doing a bit of string replacement in the source looking for places it just does a `Popen('smartctl ...` and replacing them with absolute paths. There are a few of them.

2. Tests don't actually run. Tests require pytest and will probably need a custom `checkPhase` `cd`'ing into `pySMART/test` and running `pytest`.
