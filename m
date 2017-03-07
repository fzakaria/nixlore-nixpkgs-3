From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift service tries to run even for DISPLAY-less users
Date: Tue, 07 Mar 2017 19:52:21 +0000
Message-ID: <17858.c284839020@nixpkgs.nixlore.dev>
In-Reply-To: <17858@nixpkgs.nixlore.dev>
References: <17858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17858#issuecomment-284839020
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@8573 It seems like you found a workaround for this. Is this still an issue for you?

I imagine you could probably achieve what you want by adding an if statement to check for $DISPLAY in the service configuration in nixos/modules/services/x11/redshift.nix, though I am not sure if $DISPLAY would be set at that point in the boot process
