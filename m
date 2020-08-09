From: "p4block" <p4block@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add option for silent boot
Date: Sun, 09 Aug 2020 13:52:31 +0000
Message-ID: <32555.c671054642@nixpkgs.nixlore.dev>
In-Reply-To: <32555@nixpkgs.nixlore.dev>
References: <32555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32555#issuecomment-671054642
X-GitHub-Login: p4block
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to set up quiet boot but still got the stage1 logging, thankfully I quickly encountered this post :+1: 

I found [the patch to the initrd sh script in your nixpkgs fork](
https://github.com/NixOS/nixpkgs/compare/master...peterhoeg:quiet_boot) @peterhoeg, thanks a lot. I'll be stealing that for the moment. 

Should be enough to get lazy fbcon init to work, which would allow keeping the grub splash image until getty or the DM start.
