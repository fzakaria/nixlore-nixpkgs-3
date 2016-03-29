From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos timezone: set /etc/timezone which is needed by python
Date: Tue, 29 Mar 2016 09:03:33 +0000
Message-ID: <14285.c202787603@nixpkgs.nixlore.dev>
In-Reply-To: <14285@nixpkgs.nixlore.dev>
References: <14285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14285#issuecomment-202787603
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I set the TZ variable in the systemd unit file, then it was working correctly.

Yes, you need to set $TZ in the systemd unit file, otherwise it won't be set.

> So maybe it's because the python wrapper doesn't set it correctly and that's the real issue?

I don't believe that Python wrapper scripts ought to be responsible for the $TZ variable.

> On my Arch Linux box, /etc/timezone is created, so I'm imagining there is other software out there that reads that file, so maybe for the sake of compatbility we should do this?

No, we want to avoid hidden global state as much as possible. The proper solution is to set $TZ in the systemd unit file that runs your script.
