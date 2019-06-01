From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura: support plugins, add octoprint-plugin
Date: Sat, 01 Jun 2019 10:04:02 +0000
Message-ID: <59159.rc289599818@nixpkgs.nixlore.dev>
In-Reply-To: <59159.patch.f29609060a1e@nixpkgs.nixlore.dev>
References: <59159@nixpkgs.nixlore.dev> <59159.patch.f29609060a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59159#discussion_r289599818
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cura/plugins.nix b/pkgs/applications/misc/cura/plugins.nix
> @@ -0,0 +1,33 @@
> [...]
> +    octoprint = stdenv.mkDerivation rec {
> +      name = "Cura-OctoPrintPlugin";
> +      version = "3.5";
> +
> +      src = fetchFromGitHub {
> +        owner = "fieldOfView";
> +        repo = "Cura-OctoPrintPlugin";
> +        rev = version;

In the `Cura-OctoPrintPlugin` repository, `3.5` is a branch and not a tag.  That is, it changes regularly and does not point to a fixed commit.  Please just put the latest revision here.
