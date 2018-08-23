From: "tgharib" <tgharib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam's "Steam Play" feature does not work on NixOS
Date: Thu, 23 Aug 2018 00:21:21 +0000
Message-ID: <45492.c415230372@nixpkgs.nixlore.dev>
In-Reply-To: <45492@nixpkgs.nixlore.dev>
References: <45492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45492#issuecomment-415230372
X-GitHub-Login: tgharib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the mean time, I've fixed the issue by adding this to my config:

`systemd.extraConfig = "DefaultLimitNOFILE=1048576";`

I realize now that the limit was increased in modules by modifying a systemd service. Steam doesn't use a systemd service so I guess that is not possible. I will leave the issue to be closed by a dev or steam package maintainer (to notify them of this issue with default NixOS settings).
