From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiotray-ng: init at 0.1.7
Date: Fri, 06 Oct 2017 14:22:40 +0000
Message-ID: <30105.c334769445@nixpkgs.nixlore.dev>
In-Reply-To: <30105@nixpkgs.nixlore.dev>
References: <30105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30105#issuecomment-334769445
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The app crashes for me when I select a radio station in the menu

```
$ result/bin/radiotray-ng 

(radiotray-ng:3952): Gdk-CRITICAL **: gdk_window_thaw_toplevel_updates: assertion 'window->update_and_descendants_freeze_count > 0' failed

(radiotray-ng:3952): GLib-GIO-ERROR **: Settings schema 'org.gnome.system.proxy' is not installed

fish: “result/bin/radiotray-ng” terminated by signal SIGTRAP (Trace or breakpoint trap)
```

The derivation should probably depend on `gsettings_desktop_schemas`.
