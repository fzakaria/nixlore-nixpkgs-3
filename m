From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pulseaudio equalizer "qpaeq" has missing run-time dependencies
Date: Tue, 29 Mar 2016 19:37:04 +0000
Message-ID: <8384.c203066798@nixpkgs.nixlore.dev>
In-Reply-To: <8384@nixpkgs.nixlore.dev>
References: <8384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8384#issuecomment-203066798
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it working with the help of @pikajude 

```
pactl load-module module-equalizer-sink
pactl load-module module-dbus-protocol
nix-shell -p python27Full python27Packages.pyqt4 python27Packages.dbus --command qpaeq
```

Would be nice if this could be added to the pulseaudio package
