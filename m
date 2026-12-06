From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purple-ssh: init at 3.35.0
Date: Sun, 06 Dec 2026 20:03:27 +0000
Message-ID: <587566.c7463945002@nixpkgs.nixlore.dev>
In-Reply-To: <587566@nixpkgs.nixlore.dev>
References: <587566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587566#issuecomment-7463945002
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206200327.Og0JzCOs3I93Z9ejFzl-PnjmDJQm3csp1eMW44s5ETc@z>

On aarch64-darwin with nix-darwin and `sandbox = false`, the check phase fails; aarch64-linux passes.

```
test containers::tests::list_cmd_lists_containers_in_every_local_login_shell ... FAILED
/bin/zsh None: No container runtime found. Install Docker or Podman.
test result: FAILED. 6538 passed; 1 failed
```

The test puts a fake `docker` in `PATH` and runs it through the host's `/bin/zsh`. nix-darwin's `/etc/zshenv` replaces `PATH`, so the fake `docker` is not found. With this, all 6539 tests pass:

```nix
  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
    export __NIX_DARWIN_SET_ENVIRONMENT_DONE=1
  '';
```

A sandboxed Darwin build was not tested.
