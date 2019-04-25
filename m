From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: disable tests on darwin
Date: Thu, 25 Apr 2019 13:13:55 +0000
Message-ID: <60193.c486667328@nixpkgs.nixlore.dev>
In-Reply-To: <60193@nixpkgs.nixlore.dev>
References: <60193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60193#issuecomment-486667328
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a long-term solution this doesn't look like a good idea to me but I don't mind merging it as a quick fix for the meantime :)

Looking at the end of the log it seems to fail due to `pinentry`:
```
COMPONENT
=========
  Name: pinentry
  Desc: Passphrase Entry
  Path: /nix/store/p3nkk485h969d94aqqrp4q5ni08rf7x5-pinentry-mac-0.9.4/Applications/pinentry-mac.app/Contents/MacOS/pinentry-mac
[...]
building of [...] timed out after 7200 seconds of silence
```

I'm assuming that the `pinentry` version vor Mac waits for some user input instead of running non-interactively for this test.

cc @matthewbauer (as the maintainer of `pinentry-mac`) - could you have a quick look at this?
