From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makerpm: init at 1.0
Date: Sat, 31 Dec 2016 12:35:51 +0000
Message-ID: <21529.rc94273123@nixpkgs.nixlore.dev>
In-Reply-To: <21529.patch.4073aaa7e19d@nixpkgs.nixlore.dev>
References: <21529@nixpkgs.nixlore.dev> <21529.patch.4073aaa7e19d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21529#discussion_r94273123
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/makerpm/default.nix b/pkgs/development/tools/makerpm/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ivan-tkatchev";
> +    repo = "makerpm";
> +    rev = "141a4444b9bcb1df27ee33c4e0855ab58128017e";
> +    sha256 = "1q76zv0qs5gx9w0qfd64kldw9gngafr16izh0prvw4cd8kn4cqrk";
> +  };
> +
> +  meta = {

You can use `meta = with stdenv.lib; {` so you don't have to prefix the attributes like licenses and platforms.
