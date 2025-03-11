From: "hurutparittya" <hurutparittya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: udev rules not triggered after activating a config?
Date: Tue, 11 Mar 2025 17:04:01 +0000
Message-ID: <12790.c2715094482@nixpkgs.nixlore.dev>
In-Reply-To: <12790@nixpkgs.nixlore.dev>
References: <12790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12790#issuecomment-2715094482
X-GitHub-Login: hurutparittya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently I have this in my configuration as a workaround that seems to function, but I'm sure it's all kinds of horrible. 
`systemd.services.systemd-udevd.postStop = "udevadm trigger --action=change";`
