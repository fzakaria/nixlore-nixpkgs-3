From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (jira-cli) init at 2.2
Date: Wed, 25 Apr 2018 05:33:03 +0000
Message-ID: <30833.rc183945587@nixpkgs.nixlore.dev>
In-Reply-To: <30833.patch.51f4a46af29c@nixpkgs.nixlore.dev>
References: <30833@nixpkgs.nixlore.dev> <30833.patch.51f4a46af29c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30833#discussion_r183945587
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jira_cli/default.nix b/pkgs/development/tools/jira_cli/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +    postPatch = ''
> +      substituteInPlace requirements/main.txt --replace "argparse" ""
> +    '';
> +
> +    # Tests rely on VCR cassettes being written during tests. R/O nix store prevents this.
> +    doCheck = false;
> +    #checkInputs = with pythonPackages; [ vcrpy mock hiro ];

uncomment
