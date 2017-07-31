From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Mon, 31 Jul 2017 19:13:43 +0000
Message-ID: <18315.c319167577@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-319167577
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simple solution:
- specify environments with `buildEnv` and make them accessible by overriding the package set, e.g. in `config.nix`. You could e.g. add `myEnvs.someEnv = buildEnv { ... };`
- `nix-shell -p myEnvs.buildEnv` to access your env
