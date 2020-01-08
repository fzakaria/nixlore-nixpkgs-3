From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mrsh: init at 2020-01-08
Date: Wed, 08 Jan 2020 11:31:00 +0000
Message-ID: <77307.rc364186599@nixpkgs.nixlore.dev>
In-Reply-To: <77307.patch.dd78f9c24736@nixpkgs.nixlore.dev>
References: <77307@nixpkgs.nixlore.dev> <77307.patch.dd78f9c24736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77307#discussion_r364186599
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/mrsh/default.nix b/pkgs/shells/mrsh/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname   = "mrsh";
> +  version = "ef21854fc9ce172fb1f7f580b19a89d030d67c65";
> +
> +  src = fetchFromGitHub {
> +    owner = "emersion";
> +    repo = "mrsh";
> +    rev = version;

...and specifying the commit hash only in `fetchFromGitHub`.

```suggestion
    rev = "ef21854fc9ce172fb1f7f580b19a89d030d67c65";
```
