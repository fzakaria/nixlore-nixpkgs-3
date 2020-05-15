From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimshot: init at 2020-05-08
Date: Fri, 15 May 2020 10:55:26 +0000
Message-ID: <87831.rc425723839@nixpkgs.nixlore.dev>
In-Reply-To: <87831.rc425704379@nixpkgs.nixlore.dev>
References: <87831@nixpkgs.nixlore.dev> <87831.rc425704379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87831#discussion_r425723839
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/grimshot/default.nix b/pkgs/tools/graphics/grimshot/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  # after sway-1.5 this may be switched to sway-unwrapped.src
> +  src = fetchFromGitHub {
> +    owner = "swaywm";
> +    repo = "sway";
> +    # latest change to contrib/grimshot*
> +    rev = "b1d08db5f5112ab562f89564825e3e791b0682c4";
> +    sha256 = "1j9wk2m79grhjxyx8fzgcza0virlkansl2fvlvjszk526i0igri6";
> +  };

That's a bit unfortunate, seems like there are too many commits to cherry-pick them into `sway-unwrapped`. But ideally we'd still use 1.4 then as long as it works.
