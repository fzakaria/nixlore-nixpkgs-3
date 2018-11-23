From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] singularity: 2.6.0 -> 3.0.1
Date: Fri, 23 Nov 2018 15:21:34 +0000
Message-ID: <50939.rc235970262@nixpkgs.nixlore.dev>
In-Reply-To: <50939@nixpkgs.nixlore.dev>
References: <50939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50939#discussion_r235970262
X-GitHub-Login: Mic92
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

I think we can avoid this patch by moving `singularity-suid` to `singularity-suid.org` in the package and then symlink `$out/libexec/singularity/binstarter-suid` to `/run/wrappers/bin/singularity-suid`. This way we will have an easier time updating singularity.
