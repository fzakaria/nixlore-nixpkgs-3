From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME renewals fail due to DNS being unavailable during switch
Date: Wed, 22 Apr 2020 17:58:02 +0000
Message-ID: <85794.c617936402@nixpkgs.nixlore.dev>
In-Reply-To: <85794@nixpkgs.nixlore.dev>
References: <85794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85794#issuecomment-617936402
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah no the problem is that it also stopped and started `systemd-resolved.service`. That explains haha.

Usually you'd solve this ordering problem by ordering units `After=network.target` or `After=nss-lookup.target`. (Which we already have for our ACME cert services!) But that only works for ordering things correctly during reboot.  But how to handle these kind of things in a `nixos-rebuild switch` I'm not sure. Sounds complicated to pull off correctly

`nixos-rebuild switch`'ing in place from one NixOS version to another is something I think we can no guarantee _not_ to have these kind of bugs. Given the problem fixed itself after rebooting, perhaps this shouldn't be marked as a bug and I should just close it?  ACME isn't the only thing experiencing this kind of issue.  It's inherent to how our activation logic works...

What do you think @worldofpeace ?
