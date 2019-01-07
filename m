From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Mon, 07 Jan 2019 12:37:43 +0000
Message-ID: <47059.c451921743@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-451921743
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm testing on hardware now (`20-rc2` on wayland). Looking mostly good so far. Two issues:

- [x] Toggling plugins in `device -> Advanced` will cause a crash. It looks like the `mousepad` plugin will try to load which fails on wayland:
```
jan. 07 13:23:31 x1 org.gnome.Shell.Extensions.GSConnect[1596]: [/service/device.js:loadPlugin:760]: motorola: "loading 'mousepad' plugin"
jan. 07 13:23:31 x1 org.gnome.Shell.desktop[4963]: syntax error: line 1 of stdin
jan. 07 13:23:31 x1 org.gnome.Shell.desktop[4963]: Errors encountered in stdin; not compiled.
jan. 07 13:23:31 x1 kernel: .daemon.js-wrap[1596]: segfault at c ip 00007f52d122f29f sp 00007ffd32927140 error 4 in libcaribou.so.0.0.0[7f52d1223000+20000]
```

- [x] The service will log all communications to the journal. This includes clipboard sync, which isn't ideal. Debugging like this should probably be turned off by default.
