From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Tue, 07 Nov 2017 09:54:35 +0000
Message-ID: <30284.rc149317505@nixpkgs.nixlore.dev>
In-Reply-To: <30284.patch.43ac42042948@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.patch.43ac42042948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r149317505
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -172,6 +172,13 @@ in
>           export PATH="$HOME/bin:$PATH"
>         '';

nit: why here (between `system.build.setEnvironment` and `system.activationScripts.binsh`), not in the `environment.` section above?
