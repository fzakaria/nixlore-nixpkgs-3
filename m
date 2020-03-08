From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hobbes: init at latest
Date: Sun, 08 Mar 2020 07:04:27 +0000
Message-ID: <79699.rc389341858@nixpkgs.nixlore.dev>
In-Reply-To: <79699.rc386414951@nixpkgs.nixlore.dev>
References: <79699@nixpkgs.nixlore.dev> <79699.rc386414951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79699#discussion_r389341858
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hobbes/default.nix b/pkgs/development/tools/hobbes/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "morgan-stanley";
> +    repo = "hobbes";
> +    rev = "8f920f320223f301a3e732e478a2facafd94687a";
> +    sha256 = "0av6wp3gsjnil2j8xfn3rkx2r50sfcaq19d7a8bpnfhq2z8q67kg";
> +  };
> +
> +  nativeBuildInputs = [

Did you try to put Python in `checkInputs`? Looks ok otherwise. Can't do a proper review though, since I can't test this package + I can't merge PRs ;).
