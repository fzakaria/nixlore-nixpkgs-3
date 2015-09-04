From: "noqqe" <noqqe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mlmmj: Fixed postfix config items to make module work again
Date: Fri, 04 Sep 2015 17:52:44 +0000
Message-ID: <9661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9661
X-GitHub-Login: noqqe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

current mlmmj module inserts deprecated postfix config items into the postfix config resulting in:

```
l1r4dqhqp64z-postfix-2.11.5/sbin/postconf: warning: /var/postfix/conf/main.cf: unused parameter: virtual=hash:/var/lib/mlmmj/virtuals
l1r4dqhqp64z-postfix-2.11.5/sbin/postconf: warning: /var/postfix/conf/main.cf: unused parameter: transport=hash:/var/lib/mlmmj/transports
```

Fixed by updating mlmmj module postfix.extraConfig

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9661
base-commit: 9f1a3a4b0ff90869c41efcb72ba1610dd05d10d1
