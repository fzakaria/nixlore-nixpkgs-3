From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boolector: 3.0.0 -> 3.2.1
Date: Fri, 05 Jun 2020 22:30:21 +0000
Message-ID: <88779.rc436192477@nixpkgs.nixlore.dev>
In-Reply-To: <88779.patch.76241e97ddd6@nixpkgs.nixlore.dev>
References: <88779@nixpkgs.nixlore.dev> <88779.patch.76241e97ddd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88779#discussion_r436192477
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/boolector/default.nix b/pkgs/applications/science/logic/boolector/default.nix
> @@ -1,51 +1,55 @@
> [...]
> -      name = "CVE-2019-7560.patch";
> -      url = "https://github.com/Boolector/boolector/commit/8d979d02e0482c7137c9f3a34e6d430dbfd1f5c5.patch";
> -      sha256 = "1a1g02mk8b0azzjcigdn5zpshn0dn05fciwi8sd5q38yxvnvpbbi";
> -    })
> -  ];
> +  postPatch = ''
> +    sed s@REPLACEME@file://${gtest.src}@ ${./cmake-gtest.patch} | patch -p1
> +    cat cmake/googletest-download.cmake

I think this is a debugging artifact?
