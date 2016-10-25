From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub bootloader: add forceInstall option
Date: Tue, 25 Oct 2016 08:11:57 +0000
Message-ID: <19379.c255967269@nixpkgs.nixlore.dev>
In-Reply-To: <19379@nixpkgs.nixlore.dev>
References: <19379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19379#issuecomment-255967269
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes shouldn't affect anything grub at all unless the new NixOS option is used.

That said, I agree these should be tested carefully. It is something that is important to get right and I am not terribly familiar with perl. I have successfully used these changes to install NixOS multiple times on a Linode with no issue. 

But, I believe this could create broken installs by its nature. If grub is installed forcibly even when problems are detected then it would be possible to get into a situation where you have a broken bootloader.

I think the key here is to make sure that the changes in the PR only affect users who intentionally enable the forceInstall option.
