From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qesteidutil: 3.12.5.1233 -> 3.12.10
Date: Fri, 01 Dec 2017 17:31:41 +0000
Message-ID: <32231.rc154402356@nixpkgs.nixlore.dev>
In-Reply-To: <32231.rc154400624@nixpkgs.nixlore.dev>
References: <32231@nixpkgs.nixlore.dev> <32231.rc154400624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32231#discussion_r154402356
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/qesteidutil/default.nix b/pkgs/tools/security/qesteidutil/default.nix
> @@ -1,21 +1,23 @@
> [...]
> +    owner = "open-eid";
> +    repo = "qesteidutil";
> +    # TODO: Switch back to this after next release.
> +    #rev = "v${version}";
> +    # We require the remove breakpad stuff
> +    rev = "efdfe4c5521f68f206569e71e292a664bb9f46aa";
> +    sha256 = "0zly83sdqsf9lxnfw4ir2a9vmmfba181rhsrz61ga2zzpm2wf0f0";
> +    fetchSubmodules = true;

I tried that, but the commit contains changes to the sub repository. Thus, I could not apply the patch by fetchpatch (it failed) :/
