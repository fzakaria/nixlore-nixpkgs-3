From: "benwbooth" <benwbooth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove double-backslashes from grub conf file
Date: Thu, 11 Feb 2016 20:11:21 +0000
Message-ID: <12943.c183044745@nixpkgs.nixlore.dev>
In-Reply-To: <12943@nixpkgs.nixlore.dev>
References: <12943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12943#issuecomment-183044745
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to install NixOS on our Citrix Xen server at work, but I'm having trouble setting up PV mode because of the way the grub menu.lst is generated. The splashimage, kernel, and initrd paths both end up starting with a double-backslash, which confuses pygrub. pygrub is the PV bootloader for Xen.

The double backslashes don't seem to serve any purpose, and are easy to remove using Cwd::abs_path.
