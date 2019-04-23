From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.7.6 -> 1.8.0
Date: Tue, 23 Apr 2019 23:26:26 +0000
Message-ID: <60014.c486010230@nixpkgs.nixlore.dev>
In-Reply-To: <60014@nixpkgs.nixlore.dev>
References: <60014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60014#issuecomment-486010230
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this breaks with databases other than sqlite right now, but I'm not 100% sure.

```
gitea[22208]: panic: default addr for network '/var/lib/gitea/data' unknown
gitea[22208]: goroutine 1 [running]:
gitea[22208]: code.gitea.io/gitea/vendor/github.com/go-macaron/session.Sessioner(0xc000607560, 0x1, 0x1, 0x8, 0x9)
gitea[22208]:     /build/go/src/code.gitea.io/gitea/vendor/github.com/go-macaron/session/session.go:155 +0x23e
gitea[22208]: code.gitea.io/gitea/routers/routes.NewMacaron(0xc0002272c0)
gitea[22208]:     /build/go/src/code.gitea.io/gitea/routers/routes/routes.go:142 +0xafe
gitea[22208]: code.gitea.io/gitea/cmd.runWeb(0xc0002272c0, 0x0, 0x0)
gitea[22208]:     /build/go/src/code.gitea.io/gitea/cmd/web.go:125 +0xae
gitea[22208]: code.gitea.io/gitea/vendor/github.com/urfave/cli.HandleAction(0x14af380, 0x172d400, 0xc0002272c0, 0xc000602300, 0x0)
gitea[22208]:     /build/go/src/code.gitea.io/gitea/vendor/github.com/urfave/cli/app.go:471 +0xad
gitea[22208]: code.gitea.io/gitea/vendor/github.com/urfave/cli.Command.Run(0x16c0a60, 0x3, 0x0, 0x0, 0x0, 0x0, 0x0, 0x16e3ed7, 0x16, 0x0, ...)
gitea[22208]:     /build/go/src/code.gitea.io/gitea/vendor/github.com/urfave/cli/command.go:191 +0x928
gitea[22208]: code.gitea.io/gitea/vendor/github.com/urfave/cli.(*App).Run(0xc000608000, 0xc00000e060, 0x2, 0x2, 0x0, 0x0)
gitea[22208]:     /build/go/src/code.gitea.io/gitea/vendor/github.com/urfave/cli/app.go:241 +0x658
gitea[22208]: main.main()
gitea[22208]:     /build/go/src/code.gitea.io/gitea/main.go:57 +0x426
systemd[1]: gitea.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
systemd[1]: gitea.service: Failed with result 'exit-code'.
```

The module should probably be changed to not specify `[database] → PATH = …`, when the database type is not sqlite.
