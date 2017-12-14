From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitless: init at 0.8.5
Date: Thu, 14 Dec 2017 01:47:33 +0000
Message-ID: <32611.rc156835331@nixpkgs.nixlore.dev>
In-Reply-To: <32611.rc156826313@nixpkgs.nixlore.dev>
References: <32611@nixpkgs.nixlore.dev> <32611.rc156826313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32611#discussion_r156835331
X-GitHub-Login: cransom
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

Updated. I thought I needed it previously as it was failing during testing. It turns out it's due to gitless not knowing how to deal with headless repos.
