From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackage.ppx_blob: init at 0.2
Date: Wed, 20 Jul 2016 21:55:19 +0000
Message-ID: <17129.c234095938@nixpkgs.nixlore.dev>
In-Reply-To: <17129@nixpkgs.nixlore.dev>
References: <17129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17129#issuecomment-234095938
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, the failure is because `ppx_tools` doesn't exist with ocaml `4.01` (because the `ppx` feature only exists in ocaml `4.02` or newer), so `ppx_tools` evaluates to nothing.

I guess I'll just add a `versionAtLeast` check to `ppx_blob`, like it was done for `ppx_tools`.
