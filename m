From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opening libreoffice writer's open dialog causes an immediate quit of the application
Date: Tue, 03 Sep 2013 01:17:21 +0000
Message-ID: <759.c23685016@nixpkgs.nixlore.dev>
In-Reply-To: <759@nixpkgs.nixlore.dev>
References: <759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/759#issuecomment-23685016
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure of all the plugin related environment variables.  Here is a run swriter without any environment variable set with "PLUGIN" in the name:

```
[coconnor@toast tmp]$ printenv | grep PLUGIN
QTWEBKIT_PLUGIN_PATH=
MOZ_PLUGIN_PATH=
STRIGI_PLUGIN_PATH=
ALSA_PLUGIN_DIRS=
GST_PLUGIN_PATH=
QT_PLUGIN_PATH=
[coconnor@toast tmp]$ swriter 
Fontconfig warning: "/nix/store/il0sik40qfqkmnfywhsbbzhszd0yqwb3-fontconfig-2.10.2/etc/fonts/conf.d/50-user.conf", line 9: reading configurations from ~/.fonts.conf is deprecated.
[coconnor@toast tmp]$ echo $?
139
```

Which is the same behavior as with the plugin env vars.
