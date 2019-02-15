From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to auto-mount drive as user, not root?
Date: Fri, 15 Feb 2019 10:26:21 +0000
Message-ID: <55807.c463987455@nixpkgs.nixlore.dev>
In-Reply-To: <55807@nixpkgs.nixlore.dev>
References: <55807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55807#issuecomment-463987455
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe instructions on how to mount specific drives and file systems do not necessarily need to be included in the manual, as mounting options are not a NixOS-specific thing. A short notice that device options can be set with `options` should do.

> are dmask and fmask directory permission mask and file permission mask?

yes, see `man 8 mount`, search for `dmask`

> the options list should not be separated by commas `,`.

indeed.
```
options = [ "uid=1000" "gid=1000" "dmask=007" "fmask=117" ];
```

> the mounted drives are read-only. Is this intentional? i.e. can I change the permissions or is this a filesystem driver limitation?

iirc if you have mounted a Windows 8 (and up) system partition, [it's likely that you still need to turn off Windows' Fast Boot and Hibernation behaviour.](https://www.linuxuprising.com/2019/01/fix-windows-10-or-8-partition-mounted.html)
