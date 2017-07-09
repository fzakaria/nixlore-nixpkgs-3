From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner service: add graceful termination
Date: Sun, 09 Jul 2017 19:06:27 +0000
Message-ID: <27222.rc126312829@nixpkgs.nixlore.dev>
In-Reply-To: <27222.rc126312015@nixpkgs.nixlore.dev>
References: <27222@nixpkgs.nixlore.dev> <27222.rc126312015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27222#discussion_r126312829
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
> @@ -15,6 +15,23 @@ in
>        description = "Verbatim config.toml to use";
>      };
>  
> +    graceful = mkOption {

I tought about `gracefulTermination` as well as this most accurately describes what it actually does.
