From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Fri, 16 Dec 2016 13:46:53 +0000
Message-ID: <21150.rc92813440@nixpkgs.nixlore.dev>
In-Reply-To: <21150.rc92807452@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev> <21150.rc92807452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#discussion_r92813440
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nscd-sssd.conf b/nixos/modules/services/misc/nscd-sssd.conf
> @@ -0,0 +1,15 @@
> +server-user             nscd
> +threads                 1
> +paranoia                no
> +debug-level             0
> +
> +enable-cache            passwd          no
> +enable-cache            group           no

I don't get any errors and I can see SSSD processing the request when tracing is switched on - please see above.
