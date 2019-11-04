From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfstrace: init at 0.4.3.2
Date: Mon, 04 Nov 2019 17:16:36 +0000
Message-ID: <72747.rc342168526@nixpkgs.nixlore.dev>
In-Reply-To: <72747.patch.7c723450a186@nixpkgs.nixlore.dev>
References: <72747@nixpkgs.nixlore.dev> <72747.patch.7c723450a186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72747#discussion_r342168526
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nfstrace/default.nix b/pkgs/tools/networking/nfstrace/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "nfstrace";
> +  version = "0.4.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "epam";
> +    repo = "nfstrace";
> +    rev = "${version}";

```nix
    rev = version;
```
works too, you don't need to turn it into a string if you don't have a 'v' or something like this prefixing upstream tag
(sorry I'm seeing it just now)
