From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchs3: allow to name the derivation output
Date: Wed, 02 May 2018 14:34:20 +0000
Message-ID: <39823.c385999107@nixpkgs.nixlore.dev>
In-Reply-To: <39823@nixpkgs.nixlore.dev>
References: <39823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39823#issuecomment-385999107
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, one thing I noticed with `impureEnvVars` in the past is that they always set an env var even if it's unset in the parent context (in which case it's set to empty). An empty session token will probably screw you up. In the past I've had to explicitly unset empty variables. Should probably be fixed in Nix 😄
