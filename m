From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dovecot: Fix wrong type in configFile option
Date: Fri, 04 Oct 2019 08:05:13 +0000
Message-ID: <70371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70371
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The option `services.dovecot2.configFile` is non-functional because it needs to be of type path since it's fed into `environment.etc."dovecot/dovecot.conf".source`.

###### Things done

FIxed `services.dovecot2.configFile` to require `path` rather than `string`.

Tested on our mail deployment.

###### Notify maintainers

None specified.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70371
base-commit: 2455b2e3091d406e9902dc57a9b618860d66adef
