From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: 6.08.02 -> 6.09.02
Date: Wed, 26 Apr 2017 14:18:43 +0000
Message-ID: <25231.rc113463994@nixpkgs.nixlore.dev>
In-Reply-To: <25231.patch.be9c0e8b7e09@nixpkgs.nixlore.dev>
References: <25231@nixpkgs.nixlore.dev> <25231.patch.be9c0e8b7e09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25231#discussion_r113463994
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -20,6 +20,13 @@ stdenv.mkDerivation rec {
> [...]
>      ./thisroot.patch
> +
> +    # https://sft.its.cern.ch/jira/browse/ROOT-8728
> +    (fetchpatch {
> +      url = "https://sft.its.cern.ch/jira/secure/attachment/20025/0001-std-string_view-has-no-more-to_string.patch";
> +      sha256 = "0ngyk960xfrcsj4vhr1ax8h85fx0g1cfycxi3k35a6ych2zmyg8q";
> +    })
> +    ./ROOT-8728-extra.patch

this patch was not available for as download, right?
