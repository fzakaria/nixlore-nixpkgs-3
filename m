From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencode-browse: init at 0.4.0
Date: Tue, 10 Nov 2026 18:29:53 +0000
Message-ID: <585097.rc4528886352@nixpkgs.nixlore.dev>
In-Reply-To: <585097.rc4516678720@nixpkgs.nixlore.dev>
References: <585097@nixpkgs.nixlore.dev> <585097.rc4516678720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585097#discussion_r4528886352
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261110182953.RaVzEqwzi84iHqm0y4eus_0tSll4w7D4mxMf5XnHi0A@z>

> diff --git a/pkgs/by-name/op/opencode-browse/package.nix b/pkgs/by-name/op/opencode-browse/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  makeWrapper,
> +  nodejs,
> +  jq,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "opencode-browse";
> +  version = "0.0.15";

Updated to 0.0.16 in b1b19b6. The tarball hash was taken from the npm registry's published integrity value and is validated during the build (fixed-output fetchurl derivation), and the install check now asserts `serverInfo.version == "0.0.16"`. The PR title has been updated to `opencode-browse: init at 0.0.16` as well.
