From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.scikitlearn: patching build
Date: Sun, 15 Sep 2019 21:27:16 +0000
Message-ID: <68821.rc324481954@nixpkgs.nixlore.dev>
In-Reply-To: <68821.patch.82d7833b9b65@nixpkgs.nixlore.dev>
References: <68821@nixpkgs.nixlore.dev> <68821.patch.82d7833b9b65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68821#discussion_r324481954
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikitlearn/default.nix b/pkgs/development/python-modules/scikitlearn/default.nix
> @@ -40,6 +41,15 @@ buildPythonPackage rec {
> [...]
>    checkInputs = [ pytest ];
>  
> +  patches = [
> +    # Fixes tests by changing threshold of a test-case that broke
> +    # with numpy versions >= 1.17. This should be removed for versions > 0.21.2.
> +	( fetchpatch {
> +	  url = "https://github.com/scikit-learn/scikit-learn/commit/b730befc821caec5b984d9ff3aa7bc4bd7f4d9bb.patch";
> +	  sha256 = "0i621flcfqgjcw37p96zx7hfrkghlvd88wi816i4kbs0gxg0vm6p";

I'm getting a different hash
```suggestion
	  sha256 = "0z36m05mv6d494qwq0688rgwa7c4bbnm5s2rcjlrp29fwn3fy1bv";
```
