From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledmon: init at 0.92
Date: Thu, 25 Apr 2019 16:33:54 +0000
Message-ID: <60206.rc278634211@nixpkgs.nixlore.dev>
In-Reply-To: <60206.patch.9cfb2c0697d6@nixpkgs.nixlore.dev>
References: <60206@nixpkgs.nixlore.dev> <60206.patch.9cfb2c0697d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60206#discussion_r278634211
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ledmon/default.nix b/pkgs/tools/system/ledmon/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "ledmon-${ver}";
> +  ver = "v0.92";
> +
> +  src = fetchFromGitHub {
> +    owner = "intel";
> +    repo = "ledmon";
> +    rev = "${ver}";

```suggestion
    rev = "v${version}";
```
