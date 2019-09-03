From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tab: init at 7.1
Date: Tue, 03 Sep 2019 05:33:58 +0000
Message-ID: <67965.rc320095994@nixpkgs.nixlore.dev>
In-Reply-To: <67965.patch.37d038eb2589@nixpkgs.nixlore.dev>
References: <67965@nixpkgs.nixlore.dev> <67965.patch.37d038eb2589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67965#discussion_r320095994
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/tab/default.nix b/pkgs/tools/text/tab/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "049wx24b4v8alhvc05z7snyzaf6fk9w2npc4kklp366yjl1l4qbb";
> +  };
> +
> +  buildInputs = [ python2 ];
> +
> +  doCheck = true;
> +
> +  checkPhase = ''make test'';

change to: ```checkTarget = "test";```
