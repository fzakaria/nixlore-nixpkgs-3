From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Thu, 11 May 2017 14:36:11 +0000
Message-ID: <25610.c300809016@nixpkgs.nixlore.dev>
In-Reply-To: <25610@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#issuecomment-300809016
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cmacrae, if I try running kbfs as a service without having launched the keybase server, I get a lot of these:
```
May 11 22:32:42 dolores kbfsfuse[12295]: 2017-05-11T22:32:42.545579 ▶ [WARN kbfs connection.go:370] 023 (CONN KeybaseDaemonRPC e41ff7d2) Connection: error dialing transport: dial unix /run/user/1000/keybase/keybased.sock: connect: no such file or directory
May 11 22:32:42 dolores kbfsfuse[12295]: 2017-05-11T22:32:42.545627 ▶ [WARN kbfs connection.go:535] 025 KeybaseDaemonRPC: connection error: "dial unix /run/user/1000/keybase/keybased.sock: connect: no such file or directory"; retrying in 2s
May 11 22:32:44 dolores kbfsfuse[12295]: 2017-05-11T22:32:44.545793 ▶ [WARN kbfs connection.go:370] 026 (CONN CryptoClient f336a259) Connection: error dialing transport: dial unix /run/user/1000/keybase/keybased.sock: connect: no such file or directory
May 11 22:32:44 dolores kbfsfuse[12295]: 2017-05-11T22:32:44.545835 ▶ [WARN kbfs connection.go:535] 027 CryptoClient: connection error: "dial unix /run/user/1000/keybase/keybased.sock: connect: no such file or directory"; retrying in 2s
```
