From: "ljdwigney" <ljdwigney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running a command with sudo after sshing into any user causes the ssh session to hang
Date: Thu, 17 Oct 2019 01:48:34 +0000
Message-ID: <70418.c542960628@nixpkgs.nixlore.dev>
In-Reply-To: <70418@nixpkgs.nixlore.dev>
References: <70418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70418#issuecomment-542960628
X-GitHub-Login: ljdwigney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the latest update to unstable now even doing cat or vim freezes she ssh session.


I can ssh in on the local nixos box into itself just fine. I noticed that the openssh versions were different between nixos and arch/fedora as well which might be a potential cause.


Additionally using ssh liam@nixos -vvv it seems the hanging that occurs in the subsequent attempts at sshing is an issue that's occured in various distros across the last 10ish years: the line is

debug2: channel 0: open confirm rwindow 0 rmax 32768
