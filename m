From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Tue, 10 Oct 2017 18:36:51 +0000
Message-ID: <30284.c335567751@nixpkgs.nixlore.dev>
In-Reply-To: <30284@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#issuecomment-335567751
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps:

1. Rebase [Colin's PR](https://github.com/LnL7/nix-darwin/pull/50) on the latest nix-darwin, which changes some of the setEnvironment stuff (thanks, @LnL7 !)
2. Add this line in the nix-darwin module for Fish, inside the `config = mkIf cfg.enable ...` section, after the other `environment.etc."*ShellInit"=...` entries:

```
 environment.etc."nix/support/set-environment.sh".source = "${config.system.build.setEnvironment}";
```
