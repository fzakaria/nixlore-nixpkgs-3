From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager package: Error launching. "Missing or misconfigured D-Bus session bus daemon"
Date: Tue, 05 Nov 2013 21:52:17 +0000
Message-ID: <1119.c27816072@nixpkgs.nixlore.dev>
In-Reply-To: <1119@nixpkgs.nixlore.dev>
References: <1119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1119#issuecomment-27816072
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: Thanks! `gnome3.gsettings_desktop_schemas.doCompileSchemas` fixed the last schema issue!

But there is yet another thing virt-manager needs to be able to run; the "ipaddr" python module (not in nixpkgs):

```
2013-11-05 22:43:13,230 (.virt-manager-wrapped:55): Error starting virt-manager
Traceback (most recent call last):
[....]
ImportError: No module named ipaddr
```

Updated branch: https://github.com/bjornfor/nixpkgs/tree/virt-manager-version-bump
