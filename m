From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Wed, 18 Oct 2017 10:24:57 +0000
Message-ID: <30429.c337542245@nixpkgs.nixlore.dev>
In-Reply-To: <30429@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#issuecomment-337542245
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You would have to run the following command:

```
nix-build -I nixpkgs=path/to/nixpkgs -A nasty -A sylpheed -A python27Packages.notmuch -A libsForQt5.qgpgme -A python36Packages.afew -A notmuch -A gpgstats -A gmime3 -A sup -A gpgme -A grepm -A python36Packages.notmuch -A muchsync -A neomutt -A dar -A mutt -A python27Packages.afew -A mutt-with-sidebar -A minikube -A python36Packages.pygpgme -A python27Packages.pygpgme -A libsForQt56.qgpgme
```

However it fails on macOS. If you cannot test it there, I would suggest to restrict `meta.platforms` to linux for the moment for gpg python bindings.
