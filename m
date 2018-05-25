From: "ariutta" <ariutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: "Segmentation fault: 11" on macOS
Date: Fri, 25 May 2018 00:07:42 +0000
Message-ID: <40956.c391902785@nixpkgs.nixlore.dev>
In-Reply-To: <40956@nixpkgs.nixlore.dev>
References: <40956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40956#issuecomment-391902785
X-GitHub-Login: ariutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran this from the command line:
```
DYLD_FRAMEWORK_PATH=/System/Library/Frameworks `nix-build '<nixpkgs>' -A anki --no-out-link`/bin/anki
```
and this time, Anki did open. However, I got a message in the terminal:

> 2018-05-24 16:56:57.564 python[724:8044] modalSession has been exited prematurely - check for a reentrant call to endModalSession:

and Anki displayed this message:
![anki-error](https://user-images.githubusercontent.com/1296771/40519329-d63168f0-5f73-11e8-8a8d-575d7aaa146b.png)

Could these issues be unrelated to the initial issue? When I couldn't get Anki working via Nix, I installed it using the [Anki for Mac DMG](https://apps.ankiweb.net/downloads/current/anki-2.0.50.dmg). Is there a lockfile or something that could be causing these new messages?
