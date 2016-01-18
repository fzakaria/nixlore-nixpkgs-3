From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] snapper: 0.2.4 -> 0.2.8
Date: Mon, 18 Jan 2016 15:52:28 +0000
Message-ID: <12452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12452
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update builds, but the client executable still crashes with the error:

```
> snapper create-config /home/philip
Failure (org.freedesktop.DBus.Error.ServiceUnknown).
```

I haven’t been able to find the cause other than that the service file that should create the socket is not recognized; I’m not versed enough with where dbus looks for those or if they can even be used without a module.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12452
base-commit: b4052f0a1e7dd60a900de0c78f6673621b291beb
