From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonvpn-cli: init at 1.1.2
Date: Mon, 17 Dec 2018 14:27:34 +0000
Message-ID: <52277.rc242166548@nixpkgs.nixlore.dev>
In-Reply-To: <52277.patch.5ed6db229273@nixpkgs.nixlore.dev>
References: <52277@nixpkgs.nixlore.dev> <52277.patch.5ed6db229273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52277#discussion_r242166548
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-cli/default.nix b/pkgs/applications/networking/protonvpn-cli/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +in stdenv.mkDerivation rec {
> +  name = "protonvpn-cli";
> +  version = "1.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "ProtonVPN";
> +    repo = "protonvpn-cli";
> +    rev = "006066aafae7d2c5a242c1f1694e130c59569000";

```suggestion
    rev = "v${version}";
```
since upstream has a proper release tag
