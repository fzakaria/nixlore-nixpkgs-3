From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: screen dies when ssh connection closes
Date: Sun, 29 May 2016 09:59:49 +0000
Message-ID: <15798.c222352494@nixpkgs.nixlore.dev>
In-Reply-To: <15798@nixpkgs.nixlore.dev>
References: <15798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15798#issuecomment-222352494
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok... so apparently the solution are these two commands:

```
$ loginctl enable-linger
$ alias screen='systemd-run --scope --user screen'
```

The alias command should be put into bashrc or maybe better programs.bash.interactiveShellInit
