From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Apache Flume Initial Package 1.9.0
Date: Sun, 02 Jun 2019 00:09:49 +0000
Message-ID: <58728.rc289622072@nixpkgs.nixlore.dev>
In-Reply-To: <58728.patch.293a050488ae@nixpkgs.nixlore.dev>
References: <58728@nixpkgs.nixlore.dev> <58728.patch.293a050488ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58728#discussion_r289622072
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8580,6 +8580,9 @@ in
>    apacheKafka_2_1 = callPackage ../servers/apache-kafka { majorVersion = "2.1"; };
>    apacheKafka_2_2 = callPackage ../servers/apache-kafka { majorVersion = "2.2"; };
>  
> +  apacheFlume = apacheFlume_1_9_0;
> +  apacheFlume_1_9_0 = callPackage ../servers/apache-flume { majorVersion = "1.9.0"; };

Do you think there will be reasons to keep multiple versions of flume?
It does not seem like there are multiple maintained at the same time.
If that's not the case, it'd be better not to have to maintain multiple versions for us.
