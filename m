From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx service recommendedTlsSettings leads to B grade on SSL test
Date: Wed, 23 Aug 2017 06:47:39 +0000
Message-ID: <28493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28493
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use `services.nginx.recommendedTlsSettings = true` on https://chimneygroup.com and that results in [a B grade](https://www.ssllabs.com/ssltest/analyze.html?d=chimneygroup.com) due to [weak DH](https://weakdh.org/).

On https://cipherli.st/ are recommended settings for nginx (as well as apache and lighttpd). How about we use those?

https://raymii.org/s/tutorials/Strong_SSL_Security_On_nginx.html seems to be an excellent resource on the subject, the author also wrote the SSL test that I used above.

/cc @globin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28493
