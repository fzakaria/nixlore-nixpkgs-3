From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-settings could not find the registry key file
Date: Mon, 19 Jun 2017 04:37:18 +0000
Message-ID: <17810.c309336734@nixpkgs.nixlore.dev>
In-Reply-To: <17810@nixpkgs.nixlore.dev>
References: <17810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17810#issuecomment-309336734
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@miroi 
As previously stated, the message is a non-fatal warning.  Fixing the warning requires building nvidia-settings from source to patch hard coded assumptions, if it isn't already in nixpkgs.  As well as setting up some paths and symlinks.

These are the necessary changes to fix the warning:
https://github.com/triton/triton/blob/master/pkgs/all-pkgs/n/nvidia-settings/default.nix#L78#L80
https://github.com/triton/triton/blob/master/services/n/nvidia-drivers/default.nix#L85#L90
https://github.com/triton/triton/blob/master/pkgs/all-pkgs/n/nvidia-drivers/default.nix#L410#L421
