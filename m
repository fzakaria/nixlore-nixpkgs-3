From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] terraform-providers: updates and cleanups
Date: Mon, 27 Apr 2020 12:30:12 +0000
Message-ID: <86053.rc415770538@nixpkgs.nixlore.dev>
In-Reply-To: <86053.rc415419291@nixpkgs.nixlore.dev>
References: <86053@nixpkgs.nixlore.dev> <86053.rc415419291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86053#discussion_r415770538
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/vpsadmin/default.nix b/pkgs/applications/networking/cluster/terraform-providers/vpsadmin/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "vpsfreecz";
> +    repo = "terraform-provider-vpsadmin";
> +    rev = "v${version}";
> +    hash = "sha256-+6jRjcManQdoKh7ewOJI1UaulY5OSbkIUHmtrBI33u4=";
> +  };
> +
> +  modSha256 = "sha256-gz+t50uHFj4BQnJg6kOJI/joJVE+usLpVzTqziek2wY=";

Well, we do have somewhat limited support for these kind of terraform modules with `patchGoModVendor` - maybe open an issue upstream and ask if they plan to package their modules in the future too?

Then we could use the generic updater framework we already have. cc @mmilata
