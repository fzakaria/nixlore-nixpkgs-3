From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Start new systemd services explicitly?
Date: Mon, 27 Feb 2017 13:58:51 +0000
Message-ID: <23221.c282726874@nixpkgs.nixlore.dev>
In-Reply-To: <23221@nixpkgs.nixlore.dev>
References: <23221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23221#issuecomment-282726874
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, perhaps. Although I'm a little concerned because all the stuff about `system-update.target` talks about _offline_ updates, which isn't what we want. I guess I'd make `amazon-init.service` depend on `network-online.target` and assume that it'd do the right thing and configure the network properly as a result?
