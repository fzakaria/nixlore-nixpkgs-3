From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: add TimeoutStartSec option
Date: Wed, 11 Sep 2019 06:52:43 +0000
Message-ID: <65661.c530247701@nixpkgs.nixlore.dev>
In-Reply-To: <65661@nixpkgs.nixlore.dev>
References: <65661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65661#issuecomment-530247701
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @davidak, I am slightly confused by this PR.

You say the current default set by systemd is 15s. But I don‘t think this is the case. I am curious where you got this number. At least on my systems (using nixos for two years) the timeout is and has been since the introduction of systemd in arch years ago 90s.

I mean it doesn‘t really matter, but this PR actually lowered the default TimeoutStartSec for my containers and subsequently my containers now fail more often.

So I am wondering: What do you think about raising the timeout to 90s or making this option null-able and just not setting it by default to make sure we use the systemd default (even if they change it)?
