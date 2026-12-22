From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.field-reporter: init
Date: Tue, 22 Dec 2026 19:46:40 +0000
Message-ID: <600636.rc5022989038@nixpkgs.nixlore.dev>
In-Reply-To: <600636.patch.9e31a6ca93d9@nixpkgs.nixlore.dev>
References: <600636@nixpkgs.nixlore.dev> <600636.patch.9e31a6ca93d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600636#discussion_r5022989038
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/fieldreporter/default.nix b/pkgs/by-name/an/anki/addons/fieldreporter/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    owner = "KamWithK";
> +    repo = "FieldReporter";
> +    rev = "10ebe8ccf6c20f8c41772f70dc9add2d33c54d4f";
> +    sha256 = "5/cEv5f50/TYc+AnR0c+dVoNZkFhPKAHSgeyYhOapwM=";
> +  };
> +
> +  patches = [
> +    (fetchpatch2 {

> When adding patches in this manner you should be reasonably sure that the used URL is stable. Patches referencing open pull requests will change when the PR is updated and code forges (such as GitHub) usually garbage collect commits that are no longer reachable due to rebases/amends.

Should be [vendored](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#vendoring-patches) as well as have a clear description of what the patch is for.
