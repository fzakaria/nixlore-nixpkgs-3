From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is not overriding/specializing a systemd template unit file
Date: Sat, 02 May 2020 12:29:42 +0000
Message-ID: <80933.c622946285@nixpkgs.nixlore.dev>
In-Reply-To: <80933@nixpkgs.nixlore.dev>
References: <80933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80933#issuecomment-622946285
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://unix.stackexchange.com/a/468067/135796

In order to debug your issue reliably, you can:

```
systemctl show my.service | grep ExecStart
```

And this should give you the final ExecStart systemd will eventually use.
