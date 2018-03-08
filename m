From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: fixes
Date: Thu, 08 Mar 2018 23:28:46 +0000
Message-ID: <36581.rc173325105@nixpkgs.nixlore.dev>
In-Reply-To: <36581.patch.54e2c28b09d9@nixpkgs.nixlore.dev>
References: <36581@nixpkgs.nixlore.dev> <36581.patch.54e2c28b09d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36581#discussion_r173325105
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/shell_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/shell_cmds/default.nix
> @@ -10,10 +10,12 @@ appleDerivation rec {
> [...]
>      # - w (Undefined symbol '_res_9_init')
> +    # - expr
>      substituteInPlace shell_cmds.xcodeproj/project.pbxproj \
>        --replace "FCBA168714A146D000AA698B /* PBXTargetDependency */," "" \
>        --replace "FCBA165914A146D000AA698B /* PBXTargetDependency */," "" \
> -      --replace "FCBA169514A146D000AA698B /* PBXTargetDependency */," ""
> +      --replace "FCBA169514A146D000AA698B /* PBXTargetDependency */," "" \
> +      --replace "FCBA165514A146D000AA698B /* PBXTargetDependency */," ""

Nice! Could you also take a look at network_cmds?
