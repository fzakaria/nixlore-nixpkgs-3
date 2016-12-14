From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shell_cmds: init at 198
Date: Wed, 14 Dec 2016 10:09:19 +0000
Message-ID: <21133.rc92360838@nixpkgs.nixlore.dev>
In-Reply-To: <21133.patch.83c7660279ee@nixpkgs.nixlore.dev>
References: <21133@nixpkgs.nixlore.dev> <21133.patch.83c7660279ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21133#discussion_r92360838
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/shell_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/shell_cmds/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  patchPhase = ''
> +    # disables: sh, w, test, find, su
> +    substituteInPlace shell_cmds.xcodeproj/project.pbxproj \
> +      --replace "FD6060BB1B7C03BC004BCA6A /* PBXTargetDependency */," "" \
> +      --replace "FCBA169514A146D000AA698B /* PBXTargetDependency */," "" \
> +      --replace "FCBA168B14A146D000AA698B /* PBXTargetDependency */," "" \
> +      --replace "FCBA165914A146D000AA698B /* PBXTargetDependency */," "" \
> +      --replace "FCBA168714A146D000AA698B /* PBXTargetDependency */," ""

Does this generally work between versions?
