From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between system-essential packages
Date: Tue, 19 Feb 2019 11:30:15 +0000
Message-ID: <55886.c465094341@nixpkgs.nixlore.dev>
In-Reply-To: <55886@nixpkgs.nixlore.dev>
References: <55886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55886#issuecomment-465094341
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-resolved is not enable by default so resolvconf shouln't be really pointing to resolvectl.
I think the dummy command provided for compatibility doesn't work correctly if resolved is not running and dhcpcd needs it to configure interfaces.
