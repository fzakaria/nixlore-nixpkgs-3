From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (jira-cli) init at 2.2
Date: Wed, 25 Apr 2018 05:31:47 +0000
Message-ID: <30833.rc183945459@nixpkgs.nixlore.dev>
In-Reply-To: <30833.patch.51f4a46af29c@nixpkgs.nixlore.dev>
References: <30833@nixpkgs.nixlore.dev> <30833.patch.51f4a46af29c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30833#discussion_r183945459
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5097,6 +5114,29 @@ in {
> [...]
> +      inherit pname version;
> +      sha256 = "5cb9b6cdb5ce5e8216533e342d3e1b418ddd210466834061966d7dc1a4736f2d";
> +    };
> +    propagatedBuildInputs = [ self.six ];
> +
> +    # Fails with "ImportError: cannot import name mock"
> +    doCheck = false;
> +    #checkInputs = with self; [ pytest unittest2 mock keyring ];

This can be uncommented; they will be ignored when `doCheck = false;`
