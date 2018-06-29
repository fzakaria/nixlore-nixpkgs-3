From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 1.5.0 -> 1.8.0
Date: Fri, 29 Jun 2018 08:29:07 +0000
Message-ID: <40689.c401286476@nixpkgs.nixlore.dev>
In-Reply-To: <40689@nixpkgs.nixlore.dev>
References: <40689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40689#issuecomment-401286476
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By TF do you mean the normal bazel build process or does TF do something special? `exec env - PATH=... PWD=...` is what Bazel always does, but you can pass envs through using `--action_env`, except for cc actions, see bazelbuild/bazel#3642 for example.

You can unwrap the various layer and test things by using `nix-shell` and bazel's `-s`, `--verbose_failures` and `--sandbox_debug` flags.
