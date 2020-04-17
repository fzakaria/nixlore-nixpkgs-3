From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] systemd: 243.7 -> 245
Date: Fri, 17 Apr 2020 21:35:44 +0000
Message-ID: <85334.rc410481349@nixpkgs.nixlore.dev>
In-Reply-To: <85334.rc410472721@nixpkgs.nixlore.dev>
References: <85334@nixpkgs.nixlore.dev> <85334.rc410472721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85334#discussion_r410481349
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -263,6 +296,6 @@ in stdenv.mkDerivation {
>      license = licenses.lgpl21Plus;
>      platforms = platforms.linux;
>      priority = 10;
> -    maintainers = with maintainers; [ andir eelco flokli mic92 ];

Is there any reason to do that? At least since b20a0e49c8c0d5c84b917bfbbe3f2ead31886a67 `systemd` is able to properly re-exec itself (I just tested this locally and didn't experience any issues).
