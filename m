From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networkd cannot match interface types
Date: Wed, 11 Sep 2019 11:21:04 +0000
Message-ID: <49534.c530336919@nixpkgs.nixlore.dev>
In-Reply-To: <49534@nixpkgs.nixlore.dev>
References: <49534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49534#issuecomment-530336919
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johnalotoski Can you tell me which systemd services are running during those 15-30min? Maybe a process tree could also be helpful? (`systemctl status > file` might be able to provide both at the same time.)

There is one `while …; do sleep 0.1; done` snippet in the scripted networking that could be spinning during that period of time.
