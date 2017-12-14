From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitless: init at 0.8.5
Date: Thu, 14 Dec 2017 00:37:24 +0000
Message-ID: <32611.rc156826313@nixpkgs.nixlore.dev>
In-Reply-To: <32611.patch.b401087dff95@nixpkgs.nixlore.dev>
References: <32611@nixpkgs.nixlore.dev> <32611.patch.b401087dff95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32611#discussion_r156826313
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitless/default.nix b/pkgs/applications/version-management/gitless/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "1v22i5lardswpqb6vxjgwra3ac8652qyajbijfj18vlkhajz78hq";
> +  };
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/gl --prefix PATH : ${git}/bin
> +  '';
> +
> +  propagatedBuildInputs = (with pythonPackages; [ sh pygit2 clint ]) ++ [ git ];

I expect `git` is unnecessary here, if it is merely to ensure its availability at runtime (accomplished by the wrapper alone).
