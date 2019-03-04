From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Mon, 04 Mar 2019 10:03:41 +0000
Message-ID: <45670.c469192731@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-469192731
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MasseGuillaume As far as I can see, you miss the final step of adding your certificate spec to the pki module (ultimately certmgr), which will then issue your certificates. Something along the lines of: `config.services.kubernetes.pki.certs = { inherit dev; }`. Yeah we should perhaps extend the docs to cover how to add extra custom certs.
