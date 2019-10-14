From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-networkd: Generated network configuration breaks resolved DBus API
Date: Mon, 14 Oct 2019 23:03:19 +0000
Message-ID: <18962.c541967144@nixpkgs.nixlore.dev>
In-Reply-To: <18962@nixpkgs.nixlore.dev>
References: <18962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18962#issuecomment-541967144
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Somehow, this now also causes the loopback interface to lose its configuration when resuming the machine from suspend.

This is the exact problem, I was having. Worked around it, by configuring it with 127.0.0.1

Also, `useDHCP = false` doesn't work for dynamically connected USB modems.
