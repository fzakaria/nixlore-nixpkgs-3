From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fractal Missing libsecret Dependency
Date: Fri, 28 May 2021 09:58:13 +0000
Message-ID: <88094.c850302975@nixpkgs.nixlore.dev>
In-Reply-To: <88094@nixpkgs.nixlore.dev>
References: <88094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88094#issuecomment-850302975
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! Nice catch, it does not:

```
[nix-shell:~]$ secret-tool store --label test 'foo' 'bar'
Password: 
secret-tool: Cannot create an item in a locked collection
```

```
~ » gnome-keyring-daemon --start -f                                                                                     ninjatrappeur@trantor
** Message: 11:55:17.142: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
SSH_AUTH_SOCK=/run/user/1000/keyring/ssh

** (gnome-keyring-daemon:7434): WARNING **: 11:55:32.387: couldn't create system prompt: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.gnome.keyring.SystemPrompter exited with status 1

** (gnome-keyring-daemon:7434): WARNING **: 11:55:44.454: couldn't create system prompt: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.gnome.keyring.SystemPrompter exited with status 1
```

Could this be related with https://github.com/NixOS/nixpkgs/issues/112914 ?
