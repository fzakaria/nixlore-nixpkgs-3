From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filesystems: escape spaces in fstab with \040
Date: Mon, 29 Oct 2018 00:12:51 +0000
Message-ID: <49354.rc228773029@nixpkgs.nixlore.dev>
In-Reply-To: <49354.patch.36d695f696e7@nixpkgs.nixlore.dev>
References: <49354@nixpkgs.nixlore.dev> <49354.patch.36d695f696e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49354#discussion_r228773029
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -238,10 +240,10 @@ in
>  
>          # Filesystems.
>          ${concatMapStrings (fs:
> -            (if fs.device != null then fs.device
> +            (if fs.device != null then escape fs.device
>               else if fs.label != null then "/dev/disk/by-label/${fs.label}"

Can a label have a space in it?
