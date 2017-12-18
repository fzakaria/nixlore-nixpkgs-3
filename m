From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Mon, 18 Dec 2017 04:38:24 +0000
Message-ID: <31094.rc157400036@nixpkgs.nixlore.dev>
In-Reply-To: <31094.rc157388547@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev> <31094.rc157388547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#discussion_r157400036
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
> @@ -1,129 +1,141 @@
> [...]
> -    pyEnv
> -    intltool isocodes pkgconfig
> -    gtk2 gtk3 dconf
> -    json_glib
> -    dbus libnotify gobjectIntrospection wayland
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    gconf

```
<jtojnar> yegortimoshenko: any idea why gconf is suddenly required?  [04:33]
<yegortimoshenko> jtojnar: maybe for some tools?
<jtojnar> seems to be called from here
	  https://github.com/ibus/ibus/blame/master/data/dconf/Makefile.am#L54
								        [04:35]
<yegortimoshenko> right  [04:36]
<yegortimoshenko> $ find /nix/store -name gsettings-schema-convert
<yegortimoshenko>
		 /nix/store/78a9m0l4x60b0l70nl9q5w7v226dwb1a-gconf-3.2.6/bin/gsettings-schema-convert
```
