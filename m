From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build GNOME Terminal with GNOME Shell search provider
Date: Mon, 04 Jan 2016 14:30:44 +0000
Message-ID: <12135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12135
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just learned that GNOME Terminal can be a "search provider" for GNOME Shell, which sounds like a great way to switch between terminal instances:

http://worldofgnome.org/gnome-terminal-3-12-adds-a-search-provider/

nixpkgs currently build it with "--disable-search-provider", and removing that flag fails with

```
checking for xmllint... /nix/store/ialf5d878wrf0vfx7qiwqk4ix4j7mivm-libxml2-2.9.2/bin/xmllint
checking for desktop-file-validate... /nix/store/w55sxv626kzg0pv6adzsjv3k3gjwvrb2-desktop-file-utils-0.22/bin/desktop-file-validate
checking whether to build the gnome-shell search provider... yes
checking for /nix/store/kq9pixdpx4blfa905jl2c9kc9mz26l86-gnome-terminal-3.16.1/share/dbus-1/interfaces/org.gnome.ShellSearchProvider2.xml... no
configure: error: gnome-shell search provider requested but interface definition file not found
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12135
