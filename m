From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bump terraform providers
Date: Mon, 30 Mar 2020 11:07:09 +0000
Message-ID: <83279.rc400107503@nixpkgs.nixlore.dev>
In-Reply-To: <83279.rc400101539@nixpkgs.nixlore.dev>
References: <83279@nixpkgs.nixlore.dev> <83279.rc400101539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83279#discussion_r400107503
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-all b/pkgs/applications/networking/cluster/terraform-providers/update-all
> @@ -74,69 +91,81 @@ EOF
> [...]
> -
> -Go to https://github.com/settings/tokens and create a new token with the
> -"public_repo" scope.
> -
> -Then `export GITHUB_AUTH=<your user>:<your token>` and run this script again.
> -HELP
> -  exit 1
> -fi

No. `hub` has some other environment variables (see their manpage), and they shouldn't be necessary, given we only do ~10 http requests to their API.
