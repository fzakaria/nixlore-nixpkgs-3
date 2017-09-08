From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix hw-kafka-client haskell package
Date: Fri, 08 Sep 2017 12:43:26 +0000
Message-ID: <29109.rc137780695@nixpkgs.nixlore.dev>
In-Reply-To: <29109.patch.94ba1c02f6aa@nixpkgs.nixlore.dev>
References: <29109@nixpkgs.nixlore.dev> <29109.patch.94ba1c02f6aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29109#discussion_r137780695
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -105,6 +105,12 @@ self: super: builtins.intersectAttrs super {
>      configureFlags =  "--extra-include-dirs=${pkgs.rdkafka}/include/librdkafka";
>    });
>  
> +  # library has hard coded directories that need to be removed https://github.com/NixOS/nixpkgs/pull/29109

Mentioning the URL of this pull request here is not necessary because the git history will contain that information when the PR is merged. What would be nice, though, is to report that issue *upstream* and to add an URL to that upsteam bug report in that comment instead.
