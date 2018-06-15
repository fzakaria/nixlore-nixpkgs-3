From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-hardkernel: Init at 4.14.47-139
Date: Fri, 15 Jun 2018 13:57:49 +0000
Message-ID: <41782.rc195743339@nixpkgs.nixlore.dev>
In-Reply-To: <41782.patch.0ea188d981ab@nixpkgs.nixlore.dev>
References: <41782@nixpkgs.nixlore.dev> <41782.patch.0ea188d981ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41782#discussion_r195743339
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-hardkernel-4.14.nix b/pkgs/os-specific/linux/kernel/linux-hardkernel-4.14.nix
> @@ -0,0 +1,17 @@
> [...]
> +
> +  # modDirVersion needs to be x.y.z.
> +  modDirVersion = "4.14.47";
> +
> +  # branchVersion needs to be x.y. 
> +  extraMeta.branch = "4.14";
> +
> +  src = fetchurl {

This should use `fetchFromGitHub` to avoid possibly nondeterministic GitHub tarballs.

Looks good otherwise.
