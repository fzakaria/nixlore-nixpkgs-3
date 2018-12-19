From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Loads qt plugin paths as registered...
Date: Wed, 19 Dec 2018 18:54:39 +0000
Message-ID: <44047.c448705326@nixpkgs.nixlore.dev>
In-Reply-To: <44047@nixpkgs.nixlore.dev>
References: <44047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44047#issuecomment-448705326
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like we have a large number of tickets over the last few years related to QT applications not working in nix-shell, store path invocations, etc., without the impure `nix-env` installation, so it'd be fantastic to get generic support to make them all work.  

That said, while testing to see if this handles the issue in #51597, I ran these commands from your feature branch:
```
nix-shell --pure -p heaptrack
heaptrack_gui
```
which immediately aborts with the familiar error:

    qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""

Any ideas?
