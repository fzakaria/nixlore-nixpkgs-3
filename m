From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] XP-PEN G430 Driver: init at 20190820
Date: Tue, 17 Mar 2020 01:52:17 +0000
Message-ID: <76180.rc393402205@nixpkgs.nixlore.dev>
In-Reply-To: <76180.patch.b6d1a7d209bd@nixpkgs.nixlore.dev>
References: <76180@nixpkgs.nixlore.dev> <76180.patch.b6d1a7d209bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76180#discussion_r393402205
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xp-pen-g430/default.nix b/pkgs/misc/drivers/xp-pen-g430/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "xp-pen-G430";
> +  version = "20190820";
> +
> +  src = fetchzip {
> +    url = "https://download01.xp-pen.com/file/2019/08/Linux%20Beta%20Driver(${version}).zip";
> +    sha256 = "091kfqxxj90pdmwncgfl8ldi70pdhwryh3cls30654983m8cgnby";
> +  } + ./Linux_Pentablet_V1.3.0.0.tar.gz;

```suggestion
  } + /Linux_Pentablet_V1.3.0.0.tar.gz;
```
