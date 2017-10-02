From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trezor-agent: add systemd service
Date: Mon, 02 Oct 2017 22:15:52 +0000
Message-ID: <29831.rc142269954@nixpkgs.nixlore.dev>
In-Reply-To: <29831.rc141257461@nixpkgs.nixlore.dev>
References: <29831@nixpkgs.nixlore.dev> <29831.rc141257461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29831#discussion_r142269954
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -25802,18 +25802,26 @@ EOF
> [...]
> -      sha256 = "1i5cdamlf3c0ym600pjklij74p8ifj9cv7xrpnrfl1b8nkadswbz";
> -    };
> +    src = "${pkgs.fetchFromGitHub {
> +      repo = "trezor-agent";
> +      owner = "romanz";
> +      rev = "v${version}";
> +      sha256 = "1wrmf76016ksx394l1xknnqn08sc5pid5ihri619cd83zsxpkfvk";
> +    }}/agents/trezor";

The author uploaded a new version, I'm going to update this PR this evening (-0700)
