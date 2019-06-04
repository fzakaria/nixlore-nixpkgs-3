From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Amazon Images for Aarch64
Date: Tue, 04 Jun 2019 16:44:23 +0000
Message-ID: <62042.rc290392139@nixpkgs.nixlore.dev>
In-Reply-To: <62042.rc290350770@nixpkgs.nixlore.dev>
References: <62042@nixpkgs.nixlore.dev> <62042.rc290350770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62042#discussion_r290392139
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/create-amis.sh b/nixos/maintainers/scripts/ec2/create-amis.sh
> @@ -1,279 +1,258 @@
> [...]
> +home_region=us-west-2
> +bucket=nixos-amis
> +
> +regions=(eu-west-1 eu-west-2 eu-west-3 eu-central-1
> +         us-east-1 us-east-2 us-west-1 us-west-2
> +         ca-central-1
> +         ap-southeast-1 ap-southeast-2 ap-northeast-1 ap-northeast-2
> +         ap-south-1 ap-east-1

Some regions can be individually disabled and enabled, see the Amazon docs on [Managing AWS Regions][]. I think `ap-east-1` is the only region that this applies to, and is disabled by default.

[Managing AWS Regions]: https://docs.aws.amazon.com/general/latest/gr/rande-manage.html
