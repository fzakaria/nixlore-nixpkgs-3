From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma5 activation scripts fails with unset/null XDG_CONFIG_HOME
Date: Tue, 25 Feb 2020 21:27:57 +0000
Message-ID: <80713.c591078041@nixpkgs.nixlore.dev>
In-Reply-To: <80713@nixpkgs.nixlore.dev>
References: <80713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80713#issuecomment-591078041
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this issue too, and it can be fixed by enabling this :

```
services = {
  dbus.socketActivated = true;
  xserver.startDbusSession = false;
}
```

I am not really sure why, this fix come from another issue that is plasma related.
