From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostapd service, degrated systemd dependencies
Date: Fri, 28 Sep 2018 11:50:50 +0000
Message-ID: <16090.c425411343@nixpkgs.nixlore.dev>
In-Reply-To: <16090@nixpkgs.nixlore.dev>
References: <16090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16090#issuecomment-425411343
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've tried to reproduce my original problem using (18.03) 45f52f765cd but it doesn't hit the race at all. that said, i tested:

*  without any patch -> works
* tested with my patch -> works
* tested with your patch -> works

i'll do some more investitation but don't understand why it works now.

update: 

```
nixos-rebuild -I nixpkgs=/root/nixpkgs switch
warning: Nix search path entry '/root/nixpkgs' does not exist, ignoring
```

missed the warning in the output and virtually updated the system without any patch of mine... who creates these defaults? why not 'abort' instead of warning?
