From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/etc: sanitize /etc setup script
Date: Thu, 31 May 2018 07:06:22 +0000
Message-ID: <41276.rc192005816@nixpkgs.nixlore.dev>
In-Reply-To: <41276.patch.fb7c2e835e2c@nixpkgs.nixlore.dev>
References: <41276@nixpkgs.nixlore.dev> <41276.patch.fb7c2e835e2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41276#discussion_r192005816
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/make-etc.sh b/nixos/modules/system/etc/make-etc.sh
> @@ -3,11 +3,11 @@ source $stdenv/setup
> [...]
>  
>  set -f
> -sources_=($sources)
> -targets_=($targets)
> -modes_=($modes)
> -users_=($users)
> -groups_=($groups)
> +eval "sources_=($sources)"

What does the value of $sources looks like in that case?
