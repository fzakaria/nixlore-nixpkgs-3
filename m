From: "petersjt014" <petersjt014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catcli: init at 0.5.13
Date: Fri, 03 Apr 2020 04:02:31 +0000
Message-ID: <84078.rc402724676@nixpkgs.nixlore.dev>
In-Reply-To: <84078.rc402182020@nixpkgs.nixlore.dev>
References: <84078@nixpkgs.nixlore.dev> <84078.rc402182020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84078#discussion_r402724676
X-GitHub-Login: petersjt014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/catcli/default.nix b/pkgs/tools/filesystems/catcli/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  postPatch = '' patchShebangs . '';
> +
> +  meta = with stdenv.lib; {
> +    description = "The command line catalog tool for your offline data";
> +    homepage = "https://github.com/deadc0de6/catcli";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ petersjt014 ];
> +    platforms = with platforms; [ x86_64-linux i686-linux ];

For anyone wondering this is the build log for `raspberryPi`: http://0x0.st/iu-6.txt
