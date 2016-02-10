From: "mjhoy" <mjhoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "systemctl list-unit-files" doesn't work
Date: Wed, 10 Feb 2016 18:23:32 +0000
Message-ID: <1083.c182515147@nixpkgs.nixlore.dev>
In-Reply-To: <1083@nixpkgs.nixlore.dev>
References: <1083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1083#issuecomment-182515147
X-GitHub-Login: mjhoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also see all unit files listed as in a "bad" state. Is anyone working on this?

I tracked the code down to https://github.com/NixOS/systemd/blob/nixos-v228/src/shared/install.c#L629 and if I remove the O_NOFOLLOW there, the command seems to work, at least when i run

```
$ SYSTEMCTL_INSTALL_CLIENT_SIDE=1 ./systemctl list-unit-files
```

i have not tested it in a full install.

(edit: is-enabled appears to work as well)
