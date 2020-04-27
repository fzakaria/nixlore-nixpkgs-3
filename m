From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] terraform-providers: updates and cleanups
Date: Mon, 27 Apr 2020 12:34:55 +0000
Message-ID: <86053.rc415773673@nixpkgs.nixlore.dev>
In-Reply-To: <86053.rc415419291@nixpkgs.nixlore.dev>
References: <86053@nixpkgs.nixlore.dev> <86053.rc415419291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86053#discussion_r415773673
X-GitHub-Login: Mic92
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

It's possible to use [nix-prefetch](https://github.com/msteen/nix-prefetch) to get the latest checksum. I use this in [nix-update](https://github.com/Mic92/nix-update/)
