From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (jira-cli) init at 2.2
Date: Mon, 23 Apr 2018 05:56:13 +0000
Message-ID: <30833.rc183282483@nixpkgs.nixlore.dev>
In-Reply-To: <30833.patch.51f4a46af29c@nixpkgs.nixlore.dev>
References: <30833@nixpkgs.nixlore.dev> <30833.patch.51f4a46af29c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30833#discussion_r183282483
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jira_cli/default.nix b/pkgs/development/tools/jira_cli/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +      sha256 = "314118d5d851394ebf910122fd7ce871f63581393968c71456441eb56be3b112";
> +    };
> +
> +    postPatch = ''
> +      substituteInPlace requirements/main.txt --replace "argparse" ""
> +    '';
> +
> +    doCheck = false;

Why are the tests disabled? Please include a comment.
