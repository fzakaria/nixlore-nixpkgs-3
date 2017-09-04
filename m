From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling networking.networkmanager introduces 5s pause during boot
Date: Mon, 04 Sep 2017 18:46:00 +0000
Message-ID: <28987.c327014212@nixpkgs.nixlore.dev>
In-Reply-To: <28987@nixpkgs.nixlore.dev>
References: <28987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28987#issuecomment-327014212
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems it's dbus that's hanging when trying to talk to nscd. The same issue gets triggered with hardware.pulseaudio.enable and here's what shows up in strace of dbus-daemon:

```
577   18:24:18.802532 socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 6
577   18:24:18.802560 connect(6, {sa_family=AF_UNIX, sun_path="/var/run/nscd/socket"}, 110) = 0
577   18:24:18.802580 sendto(6, "\2\0\0\0\0\0\0\0\6\0\0\0pulse\0", 18, MSG_NOSIGNAL, NULL, 0) = 18
577   18:24:18.802602 poll([{fd=6, events=POLLIN|POLLERR|POLLHUP}], 1, 5000) = 0 (Timeout)
577   18:24:23.807822 close(6)          = 0
```

I'm guessing that's somehow related to:

```
Unknown username "pulse" in message bus configuration file
```

message that appears in journalctl right after the pause.
