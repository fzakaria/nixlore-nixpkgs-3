From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add ardour 6 and make it the default
Date: Wed, 27 May 2020 22:22:34 +0000
Message-ID: <88950.rc431476359@nixpkgs.nixlore.dev>
In-Reply-To: <88950.patch.973b838178d4@nixpkgs.nixlore.dev>
References: <88950@nixpkgs.nixlore.dev> <88950.patch.973b838178d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88950#discussion_r431476359
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -4,146 +4,165 @@
> [...]
> -    rev = "ae0dcdc0c5d13483271065c360e378202d20170a";
> -    sha256 = "0mla5lm51ryikc2rrk53max2m7a5ds6i1ai921l2h95wrha45nkr";
> +    rev = version;
> +    sha256 = "162jd96zahl05fdmjwvpdfjxbhd6ifbav6xqa0vv6rsdl4zk395q";
>    };
>  
> +  patches = [
> +    # weird "as" issue: https://tracker.ardour.org/view.php?id=8096

```suggestion
    # AS=as in the environment causes build failure https://tracker.ardour.org/view.php?id=8096
```
"AS" set by binutils-wrapper:
https://github.com/NixOS/nixpkgs/blob/023e11ae3407c184eff3463eccc4460d5682a9d1/pkgs/build-support/bintools-wrapper/setup-hook.sh#L57-L66

see similar bug in other software:
https://bugzilla.mozilla.org/show_bug.cgi?id=1497286
