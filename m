From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kpasswdserver broken on 19.09
Date: Mon, 04 Nov 2019 14:43:02 +0000
Message-ID: <72150.c549385192@nixpkgs.nixlore.dev>
In-Reply-To: <72150@nixpkgs.nixlore.dev>
References: <72150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72150#issuecomment-549385192
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not only happen when trying to connect to samba shares, in my case this issue is triggered by the baloo_file_extractor indexer running in background, frequently causing kiod5 to dump core.

```
org.kde.kpasswdserver[2482]: qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
org.kde.kpasswdserver[2482]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
org.kde.kpasswdserver[2482]: Available platform plugins are: wayland-org.kde.kwin.qpa.
systemd[1]: Started Process Core Dump (PID 18682/UID 0).
dbus-daemon[2482]: [session uid=1000 pid=2454] Activated service 'org.kde.kpasswdserver' failed: Process org.kde.kpasswdserver received signal 6
xsession[2334]: kf5.kio.core: Can't communicate with kiod_kpasswdserver (for queryAuthInfo)!
systemd-coredump[18683]: Process 18681 (kiod5) of user 1000 dumped core.
```
