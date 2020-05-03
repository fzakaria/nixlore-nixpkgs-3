From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-flash: init at 0.8.0
Date: Sun, 03 May 2020 12:02:55 +0000
Message-ID: <86221.rc419093656@nixpkgs.nixlore.dev>
In-Reply-To: <86221.patch.943b7425848c@nixpkgs.nixlore.dev>
References: <86221@nixpkgs.nixlore.dev> <86221.patch.943b7425848c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86221#discussion_r419093656
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-flash/default.nix b/pkgs/development/tools/rust/cargo-flash/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "cargo-flash";
> +  version = "0.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "probe-rs";
> +    repo = pname;
> +    rev = "v" + version;

Suggested change:
```suggestion
    rev = "v${version}";
```
