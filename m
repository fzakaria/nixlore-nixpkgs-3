From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc.libbpf-tools: init at 0.37.0
Date: Mon, 09 Feb 2026 04:01:12 +0000
Message-ID: <488231.rc2780477806@nixpkgs.nixlore.dev>
In-Reply-To: <488231.patch.ffe5946480e6@nixpkgs.nixlore.dev>
References: <488231@nixpkgs.nixlore.dev> <488231.patch.ffe5946480e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488231#discussion_r2780477806
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260209040112.JDzV6e7h7cVI4Fkwswxfc0cn4f-GLJnu5nT5sPnBRvg@z>

> diff --git a/pkgs/by-name/bc/bcc/package.nix b/pkgs/by-name/bc/bcc/package.nix
> @@ -19,20 +20,59 @@
> [...]
> -  pyproject = false;
>  
>    src = fetchFromGitHub {
>      owner = "iovisor";
>      repo = "bcc";
>      tag = "v${version}";
> -    hash = "sha256-eP/VEq7cPALi2oDKAZFQGQ3NExdmcBKyi6ddRZiYmbI=";
> +    fetchSubmodules = true;

Why is this needed?
Ideally we should try to use the nixpkgs dependencies if possible.

- bpftool doesn't sound too hard -- just have the makefile BPFTOOL variable point to it
- blazesym.. isn't not packaged yet.. so that's a bit more work, but I guess it can become useful at some point


(the rationale for me is that when a new release shows up I look at the diff, but if I need to check submodules' diff as well it's much more work, so it's not a 100% blocker but it's fairly important for me)
