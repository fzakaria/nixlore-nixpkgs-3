From: "petersjt014" <petersjt014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catcli: init at 0.5.13
Date: Fri, 03 Apr 2020 03:28:04 +0000
Message-ID: <84078.rc402717082@nixpkgs.nixlore.dev>
In-Reply-To: <84078.rc402182020@nixpkgs.nixlore.dev>
References: <84078@nixpkgs.nixlore.dev> <84078.rc402182020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84078#discussion_r402717082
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

Just tried and it builds natively on mine too.
Unfortuantely, the `raspberryPi` cross-build target still doesn't work (and I haven't tested it on macos, any of the bsds or anything else) so I'm hesitant to use `all` for now.

~~If there's a platform option that just covers x64/i686/aarch64 I would feel comfortable switching to that one though.~~ There isn't one that I can find. I looked around and saw that a number of packages (such as yi) do just list those three, so I think it's fine.
