From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: 0.22.1 -> 0.24.1
Date: Tue, 10 Oct 2017 04:53:08 +0000
Message-ID: <30266.c335360474@nixpkgs.nixlore.dev>
In-Reply-To: <30266@nixpkgs.nixlore.dev>
References: <30266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30266#issuecomment-335360474
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, but I think there's two unconventional things about the affinity expression: 
- use of `buildPythonPackage` instead of `buildPythonApplication` for a library (or is affinity meant to be called interactively?
- `fetchPypi` with `pname`, `version` and `sha256` attributes is preferred over `fetchurl`
