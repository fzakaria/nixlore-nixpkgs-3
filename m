From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: qt5.qtwebengine: Fix darwin build
Date: Fri, 11 May 2018 08:45:09 +0000
Message-ID: <40149.c388301926@nixpkgs.nixlore.dev>
In-Reply-To: <40149@nixpkgs.nixlore.dev>
References: <40149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40149#issuecomment-388301926
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly enough it's the same issue again:
```
../../../../base/mac/mach_port_broker.mm:157:21: error: use of undeclared identifier 'audit_token_to_pid'
  pid_t child_pid = audit_token_to_pid(msg.trailer.msgh_audit);
```
Are the `NIX_CFLAGS_COMPILE` flags not respected for Objective-C++?
