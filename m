From: "CarlOlson" <CarlOlson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roswell: init at version 17.9.10.82
Date: Sun, 17 Sep 2017 17:27:23 +0000
Message-ID: <29478.rc139316232@nixpkgs.nixlore.dev>
In-Reply-To: <29478.rc139316067@nixpkgs.nixlore.dev>
References: <29478@nixpkgs.nixlore.dev> <29478.rc139316067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29478#discussion_r139316232
X-GitHub-Login: CarlOlson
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

It's checked for in `configure.ac`, looks like it is more of a runtime requirement. ~~Probably should put it is `buildInputs`, right?~~ Curl headers are required in source files.
