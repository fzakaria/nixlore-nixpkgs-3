From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Introduce environment.profileRelativeSessionVariables
Date: Tue, 17 Sep 2019 12:11:11 +0000
Message-ID: <68492.rc325130614@nixpkgs.nixlore.dev>
In-Reply-To: <68492.patch.866cc3e79236@nixpkgs.nixlore.dev>
References: <68492@nixpkgs.nixlore.dev> <68492.patch.866cc3e79236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68492#discussion_r325130614
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -157,6 +157,8 @@ in
>      # terminal instead of logging out of X11).
>      environment.variables = config.environment.sessionVariables;
>  
> +    environment.profileRelativeEnvVars = config.environment.profileRelativeSessionVariables;

I thought this seemed unnecesssary, then I read the comment on the assignment above.  Maybe move this up a line so it obviously belongs with the previous one.
