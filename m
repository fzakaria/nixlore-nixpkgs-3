From: "bdimcheff" <bdimcheff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] update rubygems to 2.4.8
Date: Wed, 24 Jun 2015 21:18:31 +0000
Message-ID: <8492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8492
X-GitHub-Login: bdimcheff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are certificate issues with 2.4.1 which cause gem install failures:

```
Gem::RemoteFetcher::FetchError: SSL_connect returned=1 errno=0 state=SSLv3 read server certificate B: certificate verify failed (https://rubygems.org/gems/rake-0.9.2.gem)
```

This might be worth backporting to other branches, since it's unlikely that the https version of rubygems works with any rubygems version before 2.4.4.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8492
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
