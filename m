From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sacad: init at 2.0.6
Date: Sat, 03 Feb 2018 08:07:05 +0000
Message-ID: <34458.rc165808451@nixpkgs.nixlore.dev>
In-Reply-To: <34458.patch.6dbfec433ae4@nixpkgs.nixlore.dev>
References: <34458@nixpkgs.nixlore.dev> <34458.patch.6dbfec433ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34458#discussion_r165808451
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sacad/default.nix b/pkgs/tools/misc/sacad/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1vb2y18lmsm742pwff9164plbji3vjmx06accc84vws1nv7d1rzg";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [

`with python3.pkgs;` can be dropped
