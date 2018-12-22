From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdfjs doesn't work in qutebrowser
Date: Sat, 22 Dec 2018 01:33:13 +0000
Message-ID: <52615.c449535331@nixpkgs.nixlore.dev>
In-Reply-To: <52615@nixpkgs.nixlore.dev>
References: <52615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52615#issuecomment-449535331
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested #52623 on `master` and it seems to work, even with the default backend. I'm able to view PDF files and they look good. I have no idea what is the problem on `nixos-18.09` though.

The simplest solution would probably be to backport the qutebrowser bumps to `nixos-18.09`. I won't invest any more time into fixing pdf.js on the old Qutebrowser version. Will remove the WIP label from the PR now.

I think my fix should still be backported, as it doesn't make the situation worse and it fixes a download link.
