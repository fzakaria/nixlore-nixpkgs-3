From: "cruegge" <cruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK theme not used when application is run from GNOME shell activites
Date: Wed, 13 Apr 2016 22:37:02 +0000
Message-ID: <10577.c209677296@nixpkgs.nixlore.dev>
In-Reply-To: <10577@nixpkgs.nixlore.dev>
References: <10577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10577#issuecomment-209677296
X-GitHub-Login: cruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If think the cause of the problem might be that Gnome Shell uses DBus activation if specified in the `desktop` files. So the processes get launched by the DBus daemon and inherit its environment, which unfortunately does not contain some required variables, since it is launched pretty early in the `xsession` script. I think the proper way to change the DBus environment is to use the `UpdateActivationEnvironment` method, like

```
gdbus call --session --dest org.freedesktop.DBus --object-path /org/freedesktop/DBus --method org.freedesktop.DBus.UpdateActivationEnvironment "{'FOO': '1', 'BAR': '2'}"
```

I tried injecting some variables this way and managed to get Nautilus to use my theme. The question is, which variables are necessary to get the proper behaviour? The simplest solution would be to dump the whole `env` to DBus right before launching `gnome-session`. This way, even user-defined variables from `.xprofile` would be made available, but I'm not sure if other side effects might occur.
