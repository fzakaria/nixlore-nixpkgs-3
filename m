From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bpftrace: init at unstable-2018-10-27
Date: Tue, 16 Oct 2018 01:52:13 +0000
Message-ID: <48496.rc225372252@nixpkgs.nixlore.dev>
In-Reply-To: <48496.patch.95fab6a09c4f@nixpkgs.nixlore.dev>
References: <48496@nixpkgs.nixlore.dev> <48496.patch.95fab6a09c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48496#discussion_r225372252
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bpftrace/default.nix b/pkgs/os-specific/linux/bpftrace/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    # libelf is incompatible with elfutils-libelf
> +    ++ stdenv.lib.filter (x: x != libelf) kernel.moduleBuildDependencies;
> +
> +  patches = [
> +    ./bcc-source.patch
> +    # https://github.com/iovisor/bpftrace/issues/184
> +    ./disable-gtests.patch
> +    # https://github.com/iovisor/bpftrace/pull/183

That looks like a good idea but then if I make any review fixes to that PR then it will change the hash.

How about let's let this PR stew for a few days. Maybe that PR will get merged by then and then I can remove the patch altogether.
