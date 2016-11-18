From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Kdepim 16.08
Date: Fri, 18 Nov 2016 14:54:05 +0000
Message-ID: <20531.c261550523@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531#issuecomment-261550523
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's building but not running yet. This is the error:
``` bash
$ kmail
kmail2(24875)/log_messagelist unknown: Saved theme loading failed
kmail2(24875)/log_messagelist unknown: Saved theme loading failed
kmail2(24875)/log_messagelist unknown: Saved theme loading failed
kmail2(24875)/default unknown: Could not find QtWebEngineProcess
*** KMail got signal 6 (Exiting)
*** Dead letters dumped.
kmail2(24875)/default unknown: QSocketNotifier: Invalid socket 9 and type 'Read', disabling...
KCrash: Application 'kmail' crashing...
KCrash: Attempting to start /run/current-system/sw/lib/libexec/drkonqi from kdeinit
sock_file=/run/user/1000/kdeinit5__0
```
That is after adding `/nix/store/<HASH>-qtwebengine-5.6.1-1/libexec` to `PATH`.
