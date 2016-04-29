From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notify-osd no longer builds
Date: Fri, 29 Apr 2016 08:46:37 +0000
Message-ID: <15074.c215660855@nixpkgs.nixlore.dev>
In-Reply-To: <15074@nixpkgs.nixlore.dev>
References: <15074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15074#issuecomment-215660855
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So to be clear, the dbus_glib package has:

```
outputs = [ "dev" "out" "docdev" ];
outputBin = "dev";
```

... so the pkgconfig file would need to refer to `dev` for this to work.

The GNU autoconf manual gives this explanation:

> Similar to ‘--prefix’, except that it sets the location of installed files which are architecture-dependent. The compiled ‘emacs’ binary is such a file. If this option is not given, the default ‘exec-prefix’ value inserted into generated files is set to the same value as the ‘prefix’.

which is not very helpful (to me) in describing what it should actually mean; i.e. are the apps that do things like 

```
DBUS_GLIB_BIN="`$PKG_CONFIG --variable=exec_prefix dbus-glib-1`/bin"
```

mis-using the variable (that is what `notify-osd` uses).
