From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-icon-theme: don't propagate breeze-icons dev output
Date: Mon, 21 Dec 2026 16:33:13 +0000
Message-ID: <605144.c7919195195@nixpkgs.nixlore.dev>
In-Reply-To: <605144@nixpkgs.nixlore.dev>
References: <605144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605144#issuecomment-7919195195
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221163313.4FjtnAcQX8vscK4W4I9pkNCy1l-xiqLgwRmd8ktVayw@z>

By the way, most of the remaining closure size is caused by qtbase pulled in through `libKF6BreezeIcons.so` in `breeze-icons.out` (~431MiB). It appears to make breeze icons available for KDE applications, but seems superfluous for icon themes that just use breeze as a fallback.
