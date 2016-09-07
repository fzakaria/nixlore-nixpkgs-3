From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: [WIP] new version and socket activation
Date: Wed, 07 Sep 2016 09:27:59 +0000
Message-ID: <18382.c245225798@nixpkgs.nixlore.dev>
In-Reply-To: <18382@nixpkgs.nixlore.dev>
References: <18382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18382#issuecomment-245225798
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just tried the following, which works perfectly fine:

``` sh
systemctl --user reload dbus
```

**But**, this isn't quite as good:

``` sh
systemctl --user restart dbus
```

While the dbus service restarts correctly, everything that was activated using dbus activation is no longer running (kuiserver5, kglobalaccel, kscreen_backend_launcher). The desktop otherwise runs but of course the services provided by those 3 daemons are no longer available.

I think there are 2 points here:

a) In general the user dbus service shouldn't be restarted, which is why we set `reloadIfChanged = true`.

b) In the long run, dbus will not spawn services itself, but instead use systemd for spawning (the system level dbus instance does this). I have a few services here running like that (kwalletd5, kdeconnect) and they do survive the dbus restart.
