From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-rust: init at 1.7.0
Date: Sat, 16 Mar 2019 08:26:07 +0000
Message-ID: <56622.rc266194165@nixpkgs.nixlore.dev>
In-Reply-To: <56622.patch.3039cfcfde63@nixpkgs.nixlore.dev>
References: <56622@nixpkgs.nixlore.dev> <56622.patch.3039cfcfde63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56622#discussion_r266194165
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/shadowsocks-rust/default.nix b/pkgs/tools/networking/shadowsocks-rust/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "shaodowsocks-rust";
> +  version = "1.7.0";
> +
> +  src = fetchFromGitHub {
> +    rev = "v${version}";
> +    owner = "shadowsocks";
> +    repo = "shadowsocks-rust";

```suggestion
    repo = pname;
```
