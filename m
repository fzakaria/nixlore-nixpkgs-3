From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] terraform-providers: updates and cleanups
Date: Mon, 27 Apr 2020 12:48:27 +0000
Message-ID: <86053.rc415782770@nixpkgs.nixlore.dev>
In-Reply-To: <86053.rc415419291@nixpkgs.nixlore.dev>
References: <86053@nixpkgs.nixlore.dev> <86053.rc415419291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86053#discussion_r415782770
X-GitHub-Login: zimbatm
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

There are a number of improvements that we could do around the `update-all` script that are out of scope for this PR but that would nice to have soon:

* avoid re-fetching if the version hasn't change. At the moment `update-all` prefeteches all the repos even if they are already in `data.nix`
* support a "go repo type" as a second argument to the slugs to handle these other cases
* plug with the rytantm updater bot somehow
