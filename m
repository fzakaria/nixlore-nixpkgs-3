From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mongodb: 3.4.10 -> 4.0.12
Date: Thu, 15 Aug 2019 06:27:22 +0000
Message-ID: <40082.rc314187744@nixpkgs.nixlore.dev>
In-Reply-To: <40082.patch.2934f0464161@nixpkgs.nixlore.dev>
References: <40082@nixpkgs.nixlore.dev> <40082.patch.2934f0464161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40082#discussion_r314187744
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mongodb.nix b/nixos/tests/mongodb.nix
> @@ -12,29 +12,76 @@ in {
> [...]
> +
> +  };
> +
>    testScript = ''
> -    startAll;
> -    $one->waitForUnit("mongodb.service");
> -    $one->succeed("mongo -u nixtest -p nixtest nixtest ${testQuery}") =~ /hello/ or die;
> +         $v3_4->start;

I think it would be better to have generic testScript, that's version independent.
