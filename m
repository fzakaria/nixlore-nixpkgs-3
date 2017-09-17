From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add modules for tinydns and dnscache from djbdns
Date: Sun, 17 Sep 2017 13:35:01 +0000
Message-ID: <29450.rc139310647@nixpkgs.nixlore.dev>
In-Reply-To: <29450.rc139306050@nixpkgs.nixlore.dev>
References: <29450@nixpkgs.nixlore.dev> <29450.rc139306050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29450#discussion_r139310647
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinydns.nix b/nixos/modules/services/networking/tinydns.nix
> @@ -0,0 +1,70 @@
> [...]
> +    };
> +
> +    systemd.services.tinydns = {
> +      description = "djbdns tinydns server";
> +      wantedBy = [ "multi-user.target" ];
> +      path = with pkgs; [ daemontools djbdns ];
> +      preStart = ''
> +        rm -rf /var/lib/tinydns;

I think not, but I didn't realize until I saw @Mic92's commits that it was even _possible_ to _not_ allocate a static uid.  :)  Will look into it.
