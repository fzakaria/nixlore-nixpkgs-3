From: "dipinhora" <dipinhora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: enable credential-osxkeychain for darwin
Date: Thu, 13 Oct 2016 13:20:17 +0000
Message-ID: <19459.rc83213344@nixpkgs.nixlore.dev>
In-Reply-To: <19459.rc83204047@nixpkgs.nixlore.dev>
References: <19459@nixpkgs.nixlore.dev> <19459.rc83204047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19459#discussion_r83213344
X-GitHub-Login: dipinhora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -7,6 +7,7 @@
>  , withManual ? true
>  , pythonSupport ? true
>  , sendEmailSupport
> +, darwin

I added in `darwin` because I needed it to be able to use `darwin.Security` on line 47.

I can add in a flag but it'll only be useful if building on Darwin (because it looks for `darwin.Security`) and fail if building on other platforms.

Let me know if you think a flag is needed/makes sense and I'll add it in.
