From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add traverso: init at 0.49.5
Date: Tue, 20 Nov 2018 17:51:19 +0000
Message-ID: <50747.rc235106653@nixpkgs.nixlore.dev>
In-Reply-To: <50747.patch.97d85b839a2d@nixpkgs.nixlore.dev>
References: <50747@nixpkgs.nixlore.dev> <50747.patch.97d85b839a2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50747#discussion_r235106653
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5800,6 +5800,8 @@ with pkgs;
>  
>    trash-cli = callPackage ../tools/misc/trash-cli { };
>  
> +  traverso = libsForQt5.callPackage ../applications/audio/traverso { };

It should be further down between `transgui` and `trayer`.
Reason is this is an "application" and not a "tool"
