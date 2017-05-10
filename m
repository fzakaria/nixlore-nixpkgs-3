From: "jld" <jld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression on 17.03: firefox 52 tabs keep on crashing
Date: Wed, 10 May 2017 20:37:31 +0000
Message-ID: <24295.c300605155@nixpkgs.nixlore.dev>
In-Reply-To: <24295@nixpkgs.nixlore.dev>
References: <24295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24295#issuecomment-300605155
X-GitHub-Login: jld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Syscall 302 on amd64 is `prlimit64`, which was taken care of in [Mozilla bug 1320085](https://bugzilla.mozilla.org/show_bug.cgi?id=1320085).

The real problem here is f6c1004b2a64138f84bb03c9bf473151adfa50dd, which added `--enable-content-sandbox` to the configure flags; that's not supported and should be removed.

(That commit also used `--disable-content-sandbox-reporter`, which [no longer exists](https://bugzilla.mozilla.org/show_bug.cgi?id=1037211) but used to mean that the process would just exit with no error message or crash report if it used an unexpected syscall.  So if there are any old bug reports where that was happening, that might be why.)
