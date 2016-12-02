From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntp-4.2.8p9 fails to build against libressl
Date: Fri, 02 Dec 2016 03:14:43 +0000
Message-ID: <20843.c264362958@nixpkgs.nixlore.dev>
In-Reply-To: <20843@nixpkgs.nixlore.dev>
References: <20843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20843#issuecomment-264362958
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately not. Somehow the version bump from `ntp-4.2.8p8` to `ntp-4.2.8p9` broke libressl support. We had to bump ntp to fix [quite a few security issues](http://support.ntp.org/bin/view/Main/SecurityNotice#November_2016_ntp_4_2_8p9_NTP_Se).

But at least ntp succeeds to build with `openssl-1.1.0`. That's what we're currently doing. We aren't using ntpd on production machines though.
