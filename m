From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pidgin: solve searching for plugins
Date: Fri, 04 Apr 2014 16:38:57 +0000
Message-ID: <992.c39585150@nixpkgs.nixlore.dev>
In-Reply-To: <992@nixpkgs.nixlore.dev>
References: <992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/992#issuecomment-39585150
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My only contribution to the pidgin expression was removed a trailing '.' from meta.description :-D

According to https://developer.pidgin.im/wiki/ThirdPartyPlugins, plugins should go in `~/.purple/plugins/`. So "installing" the plugin with nix will not work, because the plugin would end up in e.g. `~/.nix-profile/lib/something`.

A manual work-around is this (which I successfully tested):

```
mkdir -p ~/.purple/plugins
ln -sf $(nix-build -A pidginotr)/lib/pidgin/pidgin-otr.* ~/.purple/plugins/
```

Start pidgin, go to Tools -> Plugins and there you'll see the plugin.

According to http://pidgin.im/pipermail/devel/2009-June/008380.html, pidgin also has global directory(ies) for plugins:

```
# For plugins that are UI-independent (i.e. libpurple plugins):
/usr/lib/purple-2/

# For Pidgin plugins:
/usr/lib/pidgin/
```

(I guess the global paths really are `$PREFIX/lib/....`.)

The only fix I can think of right now is to make upstream add support for an environment variable to look for plugins, and then possibly write a wrapper.
