From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] singularity: 2.6.0 -> 3.0.1
Date: Fri, 23 Nov 2018 22:09:43 +0000
Message-ID: <50939.rc236022735@nixpkgs.nixlore.dev>
In-Reply-To: <50939.rc235970262@nixpkgs.nixlore.dev>
References: <50939@nixpkgs.nixlore.dev> <50939.rc235970262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50939#discussion_r236022735
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/singularity/suid.patch b/nixos/modules/programs/singularity/suid.patch
> @@ -0,0 +1,55 @@
> [...]
> +--- source/src/cmd/singularity/cli/actions.go
> ++++ source/src/cmd/singularity/cli/actions.go
> +@@ -261,7 +261,7 @@ func execStarter(cobraCmd *cobra.Command, image string, args []string, name stri
> + 	uid := uint32(os.Getuid())
> + 	gid := uint32(os.Getgid())
> + 
> +-	starter := buildcfg.LIBEXECDIR + "/singularity/bin/starter-suid"
> ++	starter := "/run/wrappers/bin/singularity-suid"

That's a great idea! I didn't realise links from the store to outside the store were allowed.
