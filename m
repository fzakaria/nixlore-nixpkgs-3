From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Gnome shell 3.36.1
Date: Fri, 10 Apr 2020 19:50:36 +0000
Message-ID: <84792.c612190229@nixpkgs.nixlore.dev>
In-Reply-To: <84792@nixpkgs.nixlore.dev>
References: <84792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84792#issuecomment-612190229
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wondered how does the `org.gnome.Shell.Notifications` work when it depends on `GLib` typelibs and it looks like `gjs` supports it even when it is not in `GI_TYPELIB_PATH`:

```ShellSession
$ nix run --ignore-environment -f . gjs -c gjs -c 'print(imports.gi.GLib)'
[object GIRepositoryNamespace]
```
