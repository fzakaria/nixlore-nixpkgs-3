From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/munin: change activationScript to preStart script
Date: Thu, 24 Jul 2014 14:03:53 +0000
Message-ID: <3359.c50021713@nixpkgs.nixlore.dev>
In-Reply-To: <3359@nixpkgs.nixlore.dev>
References: <3359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3359#issuecomment-50021713
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure? If that's the case, isn't this already broken? I think
activation scripts run before systemd starts multi-user.target, mening that
on boot, munin will never see e.g. postgresql running.
