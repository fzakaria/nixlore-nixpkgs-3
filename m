From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trezord: 2.0.12 -> 2.0.19 and nixos/trezord: revised and updated udev rules
Date: Sat, 22 Sep 2018 14:26:35 +0000
Message-ID: <46658.c423747820@nixpkgs.nixlore.dev>
In-Reply-To: <46658@nixpkgs.nixlore.dev>
References: <46658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46658#issuecomment-423747820
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @1000101 Can you give a short description of the purpose of the changes to the udev rules? I'm no udev expert, so it's not obvious to me what's going on.
> 
Hi Sarah! Actually, I'm from the company that is releasing the original source code and since more of us are using NixOS, we'd like to contribute and maintain the package up-to-date. 

> I'll be happy to merge after this, if it's tested and working. :)
>
Thanks a lot for asking. I was quite confident that everything is right, but since you've asked I've tested it again and found out that one model of our devices is not quite happy since it wants to use plugdev group (which is not defined by default) instead of dialout. I've committed a fix and tested rebuild on 18.03 by using the local pkgs. Both our devices are now fully functional. Thank you so much, Sarah, I appreciate it!
