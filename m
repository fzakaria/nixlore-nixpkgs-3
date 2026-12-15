From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tine-outliner: init at 0.9.2
Date: Tue, 15 Dec 2026 18:50:08 +0000
Message-ID: <581800.rc4934932938@nixpkgs.nixlore.dev>
In-Reply-To: <581800.patch.9f0fbb7f5499@nixpkgs.nixlore.dev>
References: <581800@nixpkgs.nixlore.dev> <581800.patch.9f0fbb7f5499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581800#discussion_r4934932938
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tine-outliner/package.nix b/pkgs/by-name/ti/tine-outliner/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +  buildAndTestSubdir = "src-tauri";
> +
> +  tauriBuildFlags = [
> +    "--config"
> +    (builtins.toJSON { bundle.createUpdaterArtifacts = false; })
> +  ];
> +

Further to the previous review, this makes the build work.

```suggestion

  checkFlags = [
    # only fails in mobile tests
    "--skip=owner::git_autocommit::mobile_tests::the_worker_offers_a_stale_lock_and_commits_after_the_click"
  ];

```
