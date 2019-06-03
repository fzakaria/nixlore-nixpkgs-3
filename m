From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs implicit global configuration file is an hidden source of non reproducibility
Date: Mon, 03 Jun 2019 08:01:36 +0000
Message-ID: <62513.c498154143@nixpkgs.nixlore.dev>
In-Reply-To: <62513@nixpkgs.nixlore.dev>
References: <62513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62513#issuecomment-498154143
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nix flakes branch changes the `nix` command to run in pure mode by default, making it impossible to depend on the Nixpkgs configuration file accidentally. (In pure mode, you can't access environment variables like `HOME` or read arbitrary files.)
