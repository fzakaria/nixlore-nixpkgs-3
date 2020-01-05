From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefitool: init at A55 and 0.27.0
Date: Sun, 05 Jan 2020 16:40:28 +0000
Message-ID: <57034.rc363104070@nixpkgs.nixlore.dev>
In-Reply-To: <57034.patch.65a2c708e796@nixpkgs.nixlore.dev>
References: <57034@nixpkgs.nixlore.dev> <57034.patch.65a2c708e796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57034#discussion_r363104070
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/uefitool/common.nix b/pkgs/tools/system/uefitool/common.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  passthru = {
> +    inherit version;
> +    inherit sha256;
> +    inherit installFiles;
> +  };
> +  name = "uefitool-${version}";

```suggestion
  pname = "uefitool";
  inherit version;
```
