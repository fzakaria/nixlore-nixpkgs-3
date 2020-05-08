From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kloak: init at v0.2
Date: Fri, 08 May 2020 23:41:24 +0000
Message-ID: <86824.rc422420870@nixpkgs.nixlore.dev>
In-Reply-To: <86824.patch.8e8010100a90@nixpkgs.nixlore.dev>
References: <86824@nixpkgs.nixlore.dev> <86824.patch.8e8010100a90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86824#discussion_r422420870
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kloak/default.nix b/pkgs/os-specific/linux/kloak/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "kloak";
> +  version = "v0.2";
> +
> +  src = fetchgit {
> +    url = "https://github.com/vmonaco/kloak.git";
> +    rev = "49ca7208f15b976b51df23666667f14c63a631d7";

```suggestion
    rev = "${version}";
```
