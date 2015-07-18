From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mysteriously inconsistent SSL Cert behavior with different nixpkgs versions / apps for a particular site
Date: Sat, 18 Jul 2015 19:40:53 +0000
Message-ID: <8867.c122587969@nixpkgs.nixlore.dev>
In-Reply-To: <8867@nixpkgs.nixlore.dev>
References: <8867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8867#issuecomment-122587969
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok ignore previous comment, fixing observations and summarizing gives us this:

For https://internal-tuner.pandora.com/:

Browsers (Chromium, Firefox) think certs are fine.
Python thinks certs are invalid.
Curl thinks certs are invalid on nixos-unstable/master but Ok on staging.

https://news.google.com/ works for all apps.

md5sum $SSL_CERT_FILE remains constant throughout
