From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opening luks devices fails when all have keyfiles set
Date: Tue, 10 Oct 2017 20:55:14 +0000
Message-ID: <29142.c335604972@nixpkgs.nixlore.dev>
In-Reply-To: <29142@nixpkgs.nixlore.dev>
References: <29142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29142#issuecomment-335604972
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The external encrypted disk is a USB disk and it seems it get detected to late in the process so it is not available when `cryptsetup` runs.

I think in the case where just an additional disk should be mounted encrypted, [`systemd-cryptsetup-generator`](https://www.freedesktop.org/software/systemd/man/systemd-cryptsetup-generator.html) might be useful. I'm currently looking into it.
