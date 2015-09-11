From: "noqqe" <noqqe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mlmmj: postfix master config uses deprecated nextHop instead of nexthop
Date: Fri, 11 Sep 2015 11:28:36 +0000
Message-ID: <9792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9792
X-GitHub-Login: noqqe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

this wrong variable name causes mlmmj/postfix to fail with:

```
Sep 11 13:20:30 host postfix/pipe[34899]: warning: file /var/postfix/conf/master.cf: service mlmmj: unknown macro name: "nextHop"
```

as a result, messages will not be delivered

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9792
base-commit: d5505ae75732b3313015804b915aca30746767cd
