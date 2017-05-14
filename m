From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] display-manager: systemd-udev-settle serves no purpose, boot 10% faster
Date: Sun, 14 May 2017 09:10:22 +0000
Message-ID: <25311.c301299957@nixpkgs.nixlore.dev>
In-Reply-To: <25311@nixpkgs.nixlore.dev>
References: <25311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25311#issuecomment-301299957
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the main advantage is supposed to be booting faster by about one second

It isn't - it's just a positive sideeffect. If it was, I would fully agree with you.

Running udev-settle is just the wrong way to go around it as all parts dependent on various devices should be able to declare their dependency. As we are not there quite yet, udev-settle was introduced but it was meant as a temporary solution.

The nixos tests are working here and I have been running with this change for a week or so without any problems.kk
