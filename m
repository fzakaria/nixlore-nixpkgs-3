From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_error:_while_evaluating_the_attribute_=E2=80=98pkgs?= =?utf-8?q?=E2=80=99_of_the_derivation_=E2=80=98all=E2=80=99_(cannot_conve?= =?utf-8?q?rt_a_function_to_JSON)?=
Date: Mon, 08 May 2017 03:59:46 +0000
Message-ID: <25510.c299767685@nixpkgs.nixlore.dev>
In-Reply-To: <25510@nixpkgs.nixlore.dev>
References: <25510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25510#issuecomment-299767685
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shouldn't
`all = with pkgs; buildEnv`
be
`all = with pkgs_; buildEnv`
?

Also, drop the `with import <nixpkgs> {};` because it may confuse things later (https://github.com/NixOS/nix/issues/1361).

Also, but I'm not 100% sure, you may want to pass `pkgs = pkgs_;` to `androidenv`.
