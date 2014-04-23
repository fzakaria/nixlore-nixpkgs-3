From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MediaWiki fails to initialize the database
Date: Wed, 23 Apr 2014 20:21:14 +0000
Message-ID: <2366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2366
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the startup script fails to authenticate; when I try to run the part which creates the tables manually as root I get the following error: 

```
$ psql -U "mediawiki" "mediawiki"
psql: FATAL:  Peer authentication failed for user "mediawiki"
```

This also fails for me as root with

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2366
