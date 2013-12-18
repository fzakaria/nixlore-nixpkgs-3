From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PostgreSQL service overrides 'authentication' option
Date: Wed, 18 Dec 2013 10:19:33 +0000
Message-ID: <1395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1395
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mentioned this a while ago (https://github.com/NixOS/nixpkgs/issues/1105) but I do think this is a problem. The service defines a default authentication that cannot be changed. I don't want to use local `ident` or `md5` authentication at all, I just want to use `trust`. It's impossible for me to set this, because my setting gets added after the default lines. [PostgreSQL documentation](http://www.postgresql.org/docs/9.1/static/auth-pg-hba-conf.html) states there is no fall-through of rules, so `md5` is tried first, which fails and then I'm out of luck.

I would prefer it if we moved these rules either to the option default, or we added these defaults after user configuration so they can be overriden. Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1395
