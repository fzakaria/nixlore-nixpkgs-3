From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-update-activation-environment is broken
Date: Wed, 05 Oct 2016 07:53:39 +0000
Message-ID: <17943.c251606778@nixpkgs.nixlore.dev>
In-Reply-To: <17943@nixpkgs.nixlore.dev>
References: <17943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17943#issuecomment-251606778
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vandenoever, the patch is upstream, but deactivated by default. Try this:

``` nix
services.dbus.socketActivated = true;
```

`dbus` doesn't like being restarted due to the processes it spawns being killed without a way to restart them, so I will suggest you try rebooting afterwards. That situation will improve once more user services are converted for spawning by systemd.
