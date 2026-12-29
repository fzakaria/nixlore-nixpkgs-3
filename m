From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: preserve string types in YAML manifests
Date: Tue, 29 Dec 2026 16:28:56 +0000
Message-ID: <608946.rc5088290211@nixpkgs.nixlore.dev>
In-Reply-To: <608946.patch.70ca8bf7351c@nixpkgs.nixlore.dev>
References: <608946@nixpkgs.nixlore.dev> <608946.patch.70ca8bf7351c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608946#discussion_r5088290211
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229162856.QMMaSfeNmsUBIRcckvUi6FIaRZJ4fwe1P8Zi89r_7No@z>

> diff --git a/nixos/tests/rancher/auto-deploy.nix b/nixos/tests/rancher/auto-deploy.nix
> @@ -231,6 +253,7 @@ in
>    testScript = # python

wouldn't it be much better to put the python code into it's own `test_yaml.py`? Or, which would be a very good extension in this case, just use the `nix-writer` for [python3](https://nixos.wiki/wiki/Nix-writers#Python3)
