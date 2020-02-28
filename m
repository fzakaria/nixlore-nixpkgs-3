From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wantedBy not working when used from upstream systemd units
Date: Fri, 28 Feb 2020 09:12:28 +0000
Message-ID: <81138.c592421451@nixpkgs.nixlore.dev>
In-Reply-To: <81138@nixpkgs.nixlore.dev>
References: <81138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81138#issuecomment-592421451
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing that the `[Install]` section, which is put into effect by `systemctl enable` which in turn creates symlinks in `/etc/systemd/system/multi-user.target.wants` (for instance), is not currently respected by `systemd.packages`. EDIT: i.e. we need to use or emulate the behaviour of `systemctl enable`
