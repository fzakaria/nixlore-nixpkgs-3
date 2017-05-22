From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Gitlab runner update
Date: Mon, 22 May 2017 22:13:41 +0000
Message-ID: <26003.rc117857677@nixpkgs.nixlore.dev>
In-Reply-To: <26003.rc117853914@nixpkgs.nixlore.dev>
References: <26003@nixpkgs.nixlore.dev> <26003.rc117853914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26003#discussion_r117857677
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix b/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix
> @@ -32,6 +32,8 @@ buildGoPackage rec {
>      sha256 = "0n8hcj2b1pb95x4bd7fb9ri43vgc4h2dj2v3iiziw2imqjyphfx4";
>    };
>  
> +  patches = [ ./v1-fix-shell-path.patch ];

My problem with that dirty patch is that it breaks gitlab-runner from nixpkgs for non-NixOS environments. I'm trying to convince some colleagues who are proficient in go to implement shell path lookup through the PATH environment variable. So we hopefully get a proper fix upstream soon. :)
