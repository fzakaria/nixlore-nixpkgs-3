From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pidgin does not find icon for SIPE plugin
Date: Tue, 15 Sep 2015 13:58:52 +0000
Message-ID: <9874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9874
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether this is a pidgin or pidgin-sipe (the plugin) issue, but the result is no icon.

I see in the log that pidgin-sipe looks for its icon in pidgin directory:

```
$ pidgin -d
...
(15:51:57) gtkutils: gdk_pixbuf_new_from_file() returned nothing for file /nix/store/adb6bqnpnyb4crb8wl2ibq0sywmgfnp5-pidgin-2.10.11/share/pixmaps/pidgin/protocols/16/sipe.png: Failed to open file '/nix/store/adb6bqnpnyb4crb8wl2ibq0sywmgfnp5-pidgin-2.10.11/share/pixmaps/pidgin/protocols/16/sipe.png': No such file or directory
```

sipe.png is found in _pidgin-sipe_ output:

```
$ find /nix/store/1i0mdncw7a34jp23hifmvcdk5kk4dimj-pidgin-sipe-1.18.1 -name sipe.png
/nix/store/1i0mdncw7a34jp23hifmvcdk5kk4dimj-pidgin-sipe-1.18.1/share/pixmaps/pidgin/protocols/24/sipe.png                                                                                                                                    
/nix/store/1i0mdncw7a34jp23hifmvcdk5kk4dimj-pidgin-sipe-1.18.1/share/pixmaps/pidgin/protocols/48/sipe.png                                                                                                                                    
/nix/store/1i0mdncw7a34jp23hifmvcdk5kk4dimj-pidgin-sipe-1.18.1/share/pixmaps/pidgin/protocols/22/sipe.png                                                                                                                                    
/nix/store/1i0mdncw7a34jp23hifmvcdk5kk4dimj-pidgin-sipe-1.18.1/share/pixmaps/pidgin/protocols/16/sipe.png                                                                                                                                    
/nix/store/1i0mdncw7a34jp23hifmvcdk5kk4dimj-pidgin-sipe-1.18.1/share/pixmaps/pidgin/protocols/32/sipe.png                                                                                                                                    
```

I use `pidgin-with-plugins.override { plugins = [ pidginsipe ]; }`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9874
