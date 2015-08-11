From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virt-manager: Settings schema [..] is not installed
Date: Tue, 11 Aug 2015 20:43:45 +0000
Message-ID: <9208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9208
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[clemens@nixos:~]$ virt-manager --no-fork
[...]
(virt-manager:2414): GLib-GIO-ERROR **: Settings schema 'org.virt-manager.virt-manager' is not installed
Trace/breakpoint trap
```

It looks like the output dir for the gsettings-schemas changed -- maybe because of some build dependency updates? -- and hand-massaging the GSETTINGS_SCHEMA_DIR path in the wrapper script fixes that.

The analogous change to the hand-massaging in the post_install section should be:

```
            --prefix GSETTINGS_SCHEMA_DIR : $out/share/glib-2.0/schemas \
```

to

```
            --prefix GSETTINGS_SCHEMA_DIR : $out/share/gsettings-schemas/virt-manager-1.2.1/glib-2.0/schemas \
```

I haven't gotten time to test it properly yet. I'll submit a fix if nobody beats me to it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9208
