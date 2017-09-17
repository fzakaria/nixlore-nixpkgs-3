From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roswell: init at version 17.9.10.82
Date: Sun, 17 Sep 2017 19:10:38 +0000
Message-ID: <29478.rc139318639@nixpkgs.nixlore.dev>
In-Reply-To: <29478.rc139316067@nixpkgs.nixlore.dev>
References: <29478@nixpkgs.nixlore.dev> <29478.rc139316067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29478#discussion_r139318639
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/roswell/default.nix b/pkgs/development/tools/misc/roswell/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "1064lj5hy70j7nkf46h7pg5yvksgaj3k9aha7gp09hd826857q4m";
> +  };
> +
> +  preConfigure = ''
> +    sh bootstrap
> +  '';
> +
> +  nativeBuildInputs = [ autoconf automake curl ];

Even if it's just headers, I still think build inputs makes more sense, but if it isn't linking against anything or invoking anything then I suppose it's all the same.
