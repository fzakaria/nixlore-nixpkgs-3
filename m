From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-image: switch to use the common make-disk-image.nix
Date: Wed, 26 Apr 2017 03:35:36 +0000
Message-ID: <25197.c297228314@nixpkgs.nixlore.dev>
In-Reply-To: <25197@nixpkgs.nixlore.dev>
References: <25197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25197#issuecomment-297228314
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, haven't reviewed the  commits or anything. The only trick here should b.... use a new enough version of qemu and pass `-o force_size` so that it aligns on the correct boundary. I'd be shocked to hear that azure is allowing mis-rounded VHDs. Last time that was permitted by the platform it had some not good effects.

When I did this hacky stuff previously, I was just adding an extra qemu package that didn't have the regression and was using it to build the Azure image. Now, you should be able to just remove the custom qemu version and just make sure the correct `-o force_size` (or whatever, from the Launchpad Issue) is present on the call to qemu-img to convert.
