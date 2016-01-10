From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solaar: init at 0.9.2
Date: Sun, 10 Jan 2016 03:29:55 +0000
Message-ID: <12221.c170306645@nixpkgs.nixlore.dev>
In-Reply-To: <12221@nixpkgs.nixlore.dev>
References: <12221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12221#issuecomment-170306645
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found two issues.
1. I tried to install package on another computer and looks like I have different set of packages there because I've got an error:

```
** (.solaar-wrapped:19916): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
/nix/store/7csfrad0pzkiqisng5lr54l8i6bdyqjl-python3.4-solaar-0.9.4/bin/..solaar-wrapped-wrapped:45: PyGIWarning: Gtk was imported without specifying a version first. Use gi.require_version('Gtk', '3.0') before import to ensure that the right version gets loaded.
  solaar.gtk.main()

(.solaar-wrapped:19916): GLib-GIO-CRITICAL **: g_file_new_for_path: assertion 'path != NULL' failed
solaar: error: Argument 0 does not allow None as a value
```

Probably I'm missing some dependency. I'll look into that.
2. when I use python package function the package name is changed to python3.4-solaar, but attribute name is solaar (as this is not python module, it's an app). Is it possible to build package with that python function but keep the name?
