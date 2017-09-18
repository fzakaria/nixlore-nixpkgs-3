From: "lpaulmp" <lpaulmp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Mon, 18 Sep 2017 03:16:09 +0000
Message-ID: <24172.c330121154@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-330121154
X-GitHub-Login: lpaulmp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirm that adding this work around `systemd.targets."multi-user".conflicts = [ "getty@tty1.service" ]` fixes gdm.
