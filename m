From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS Printers not found in GTK applications
Date: Thu, 10 Oct 2019 05:06:45 +0000
Message-ID: <69559.c540365098@nixpkgs.nixlore.dev>
In-Reply-To: <69559@nixpkgs.nixlore.dev>
References: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-540365098
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I've found an evidence I'm not the only one experiencing the "Unable to copy PPD file" error:

https://bbs.archlinux.org/viewtopic.php?pid=1861730#p1861730

On NixOS, I've managed to copy the ppd file from the store, `gzip --decompress` it, and fix it by removing every line containing "Custom" at the beginning of it. I've filled a bug report to hplip: https://bugs.launchpad.net/hplip/+bug/1847563

Never mind that, this doesn't have to do anything with what printer driver / ppd is used..

The problem is that GTK isn't able to locate printers using DNS-SD. It doesn't even use CUPS at all.
