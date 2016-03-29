From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos timezone: set /etc/timezone which is needed by python
Date: Tue, 29 Mar 2016 08:42:04 +0000
Message-ID: <14285.c202779930@nixpkgs.nixlore.dev>
In-Reply-To: <14285@nixpkgs.nixlore.dev>
References: <14285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14285#issuecomment-202779930
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed in a python package I created that it was unable to detect the timezone and then fell back to UTC. If I set the TZ variable in the systemd unit file, then it was working correctly.

So maybe it's because the python wrapper doesn't set it correctly and that's the real issue?

On my Arch Linux box, /etc/timezone is created, so I'm imagining there is other software out there that reads that file, so maybe for the sake of compatbility we should do this?
