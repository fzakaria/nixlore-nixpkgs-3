From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crex: init at 0.2.5
Date: Tue, 29 Jan 2019 13:35:54 +0000
Message-ID: <54883.rc251834004@nixpkgs.nixlore.dev>
In-Reply-To: <54883.patch.c50468a01ec2@nixpkgs.nixlore.dev>
References: <54883@nixpkgs.nixlore.dev> <54883.patch.c50468a01ec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54883#discussion_r251834004
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/crex/default.nix b/pkgs/tools/misc/crex/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt --replace "/usr/local/bin" "bin"
> +  '';
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Explore, test, and check regular expressions in the terminal.";

```suggestion
    description = "Explore, test, and check regular expressions in the terminal";
```
