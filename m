From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meliae: init at 0.4.0
Date: Wed, 18 Oct 2017 12:06:51 +0000
Message-ID: <30508.rc145393379@nixpkgs.nixlore.dev>
In-Reply-To: <30508.patch.6daba7788495@nixpkgs.nixlore.dev>
References: <30508@nixpkgs.nixlore.dev> <30508.patch.6daba7788495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30508#discussion_r145393379
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11650,6 +11650,10 @@ in {
>      };
>    };
>  
> +  meliae = if ! isPy3k then

use `disabled = isPy3k;` in the expression instead
