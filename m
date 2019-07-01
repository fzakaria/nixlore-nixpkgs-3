From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gsctl: init at 0.15.4
Date: Mon, 01 Jul 2019 15:15:10 +0000
Message-ID: <63960.rc299093276@nixpkgs.nixlore.dev>
In-Reply-To: <63960.patch.4032ca6bf098@nixpkgs.nixlore.dev>
References: <63960@nixpkgs.nixlore.dev> <63960.patch.4032ca6bf098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63960#discussion_r299093276
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gsctl/default.nix b/pkgs/applications/misc/gsctl/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  name = "gsctl-${version}";
> +  version = "0.15.1";
> +
> +  goPackagePath = "github.com/giantswarm/gsctl";
> +
> +  src = fetchFromGitHub {
> +    owner = "giantswarm";
> +    repo = "gsctl";

Can you use ``pname`` instead of name and use it here?
