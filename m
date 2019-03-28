From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcatcher: 0.6.5 -> 0.7.1
Date: Thu, 28 Mar 2019 01:53:11 +0000
Message-ID: <56575.c477413056@nixpkgs.nixlore.dev>
In-Reply-To: <56575@nixpkgs.nixlore.dev>
References: <56575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56575#issuecomment-477413056
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofBorg seems to apply this properly on the current master, I get the same error locally when rebasing your branch onto `master` (7e8d125e19e2f82af7852f0e9f6091ca56c363da in my case):
```
machine# [   11.241912] mailcatcher[782]: Starting MailCatcher
machine: running command: nc -z localhost 1025
machine: exit status 1
(0.03 seconds)
machine# [   11.820546] mailcatcher[782]: ==> smtp://127.0.0.1:1025
machine# [   12.069383] mailcatcher[782]: /nix/store/f5nbyswzirqqiwgbq7f42slslyw1args-ruby2.5.5-thin-1.5.1/lib/ruby/gems/2.5.0/gems/thin-1.5.1/lib/thin/server.rb:104: warning: constant ::Fixnum is deprecated
machine# [   12.081162] mailcatcher[782]: ==> http://127.0.0.1:1080/
machine: running command: nc -z localhost 1025
machine# Connection to localhost 1025 port [tcp/blackjack] succeeded!
machine: exit status 0
(0.02 seconds)
(2.15 seconds)
machine: must succeed: echo "this is the body of the email" | mail -s "subject" root@example.org
machine# [   13.992932] mailcatcher[782]: ==> SMTP: Received message from '<root@machine>' (277 bytes)
machine# [   13.999045] sSMTP[802]: Sent mail for root@machine (221 Ok) uid=0 username=root outbytes=360
machine: exit status 0
(1.31 seconds)
machine: must succeed: curl http://localhost:1080/messages/1.json
machine: exit status 0
(0.10 seconds)
error: Died at (eval 19) line 6, <__ANONIO__> line 645.
(16.17 seconds)
Died at (eval 19) line 6, <__ANONIO__> line 645.
cleaning up
killing machine (pid 594)
(0.00 seconds)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/26fd8x881ih72vbkhsa1pj50z2cm88ag-vm-test-run-mailcatcher.drv' failed with exit code 255
error: build of '/nix/store/26fd8x881ih72vbkhsa1pj50z2cm88ag-vm-test-run-mailcatcher.drv' failed
```
