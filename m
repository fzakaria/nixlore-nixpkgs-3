From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager needs dconf as runtime dependencie to store settings
Date: Fri, 28 Dec 2018 01:39:38 +0000
Message-ID: <52777.c450269577@nixpkgs.nixlore.dev>
In-Reply-To: <52777@nixpkgs.nixlore.dev>
References: <52777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52777#issuecomment-450269577
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please explain this:
```
$ nixos-option programs.dconf.enable
Value:
true

Default:
false
```

```
$virt-manager
[...]
(virt-manager:28463): dconf-WARNING **: 02:35:33.888: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
```
Your suggestion of using `programs.dconf.enable = true` **does not** work, adding dconf to the system environment **does**. I'm confused.
