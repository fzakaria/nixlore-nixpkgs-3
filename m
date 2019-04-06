From: "rhokue" <rhokue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Workaround to make `which` a run-time dependency
Date: Sat, 06 Apr 2019 00:12:53 +0000
Message-ID: <58989.c480456826@nixpkgs.nixlore.dev>
In-Reply-To: <58989@nixpkgs.nixlore.dev>
References: <58989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58989#issuecomment-480456826
X-GitHub-Login: rhokue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, @veprbl, but [stracing R showed](https://github.com/NixOS/nixpkgs/issues/58963#issuecomment-480100164) that R is indeed trying to access to `which` under `/nix/store`.

Also, after `configurePhase`, the file `config.status` contained the line `S["WHICH"]="/nix/store/ckd1dy6llxr1s17f9x27p9jwzdanl5yx-which-2.21/bin/which"` and `config.log` contained the line `ac_cv_path_WHICH=/nix/store/ckd1dy6llxr1s17f9x27p9jwzdanl5yx-which-2.21/bin/which`.
