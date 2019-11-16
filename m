From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lazygit: 0.8 -> 0.10.6
Date: Sat, 16 Nov 2019 10:39:26 +0000
Message-ID: <73471.rc347086339@nixpkgs.nixlore.dev>
In-Reply-To: <73471.patch.6ddb1d9fbeaa@nixpkgs.nixlore.dev>
References: <73471@nixpkgs.nixlore.dev> <73471.patch.6ddb1d9fbeaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73471#discussion_r347086339
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/lazygit/default.nix b/pkgs/development/tools/lazygit/default.nix
> @@ -11,14 +11,14 @@ buildGoPackage rec {
>    src = fetchFromGitHub {
>      owner = "jesseduffield";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "0zynw5gr96a59x1qshzhhvld883ndf1plnw6l9dbhmff0wcfv6l1";
> +    rev = "963c034b481e6676656e981cbc8e2f923cc1ac41";

```suggestion
    rev = "v${version}";
```

Please keep it that way. When the package is version 0.10.6 we actually want that.
If you want to add some patches on top that's okay.

But they seem to make new releases very quickly, so we can just update it again, then, to include your favorite patches from master :)
