From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Feature/mingw coreutils
Date: Wed, 18 Jul 2018 04:02:51 +0000
Message-ID: <43710.rc203245511@nixpkgs.nixlore.dev>
In-Reply-To: <43710.rc203245317@nixpkgs.nixlore.dev>
References: <43710@nixpkgs.nixlore.dev> <43710.rc203245317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43710#discussion_r203245511
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -10,6 +10,7 @@
>  
>  assert aclSupport -> acl != null;
>  assert selinuxSupport -> libselinux != null && libsepol != null;
> +assert hostPlatform.libc != "msvcrt";

fair point.
