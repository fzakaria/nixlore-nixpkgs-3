From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] buildbot: Python 3 support and other improvements
Date: Thu, 11 Oct 2018 21:40:48 +0000
Message-ID: <45890.rc224613191@nixpkgs.nixlore.dev>
In-Reply-To: <45890.patch.73c523a605d4@nixpkgs.nixlore.dev>
References: <45890@nixpkgs.nixlore.dev> <45890.patch.73c523a605d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45890#discussion_r224613191
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildbot/worker.nix b/nixos/modules/services/continuous-integration/buildbot/worker.nix
> @@ -59,6 +93,24 @@ in {
>          description = "Specifies the Buildbot Worker password.";
>        };
>  
> +      workerPassFile = mkOption {
> +        default = pkgs.writeText "buildbot-worker-password" cfg.workerPass;

This should be moved to the `config` section of this module, because I think this can cause the documentation to be rebuilt when you change the password (because the docs render the default, and the default depends on the config).

So something like
```nix
config = {
  services.buildbot-worker.workerPassFile = mkDefault (pkgs.writeText ...);
}
```
