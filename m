From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: 6.08.02 -> 6.09.02
Date: Wed, 26 Apr 2017 17:37:22 +0000
Message-ID: <25231.rc113516454@nixpkgs.nixlore.dev>
In-Reply-To: <25231.rc113463994@nixpkgs.nixlore.dev>
References: <25231@nixpkgs.nixlore.dev> <25231.rc113463994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25231#discussion_r113516454
X-GitHub-Login: veprbl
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

No, this one I had to make myself.

There is a certain commit in root-project/root#522 which might have a similar effect. But that commit is not permanently stored on github and can be removed at any moment. Also their approach is to mark ```operator std::string_view()``` as ```explicit``` which might or might not be accepted. The way I do my patching will force user to do explicit conversions, which should be always forward-compatible with future possible upstream. This is because it will not allow to write code that won't be compatible if the ```explicit```-based solution is not accepted.

If you want, I can publish my patch as a gist and never delete it. Or I can try to put it on their bugtracker, I hope they won't mind :)
