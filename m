From: "xenoscopic" <xenoscopic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutagen doesn't install mutagen agents
Date: Tue, 07 Jul 2020 23:42:14 +0000
Message-ID: <81219.c655195929@nixpkgs.nixlore.dev>
In-Reply-To: <81219@nixpkgs.nixlore.dev>
References: <81219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81219#issuecomment-655195929
X-GitHub-Login: xenoscopic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick update:  Mutagen v0.11.2 and later support looking for the `mutagen-agents.tar.gz` bundle in a `libexec` directory (assuming a Filesystem Hierarchy Standard layout), so a layout of the form:

```
bin/
    mutagen
libexec/
    mutagen-agents.tar.gz
```

should now work (in addition to the option of installing the bundle directly alongside the executable).

This also works in a [Homebrew](https://brew.sh/)-style setup where the `mutagen` binary is symlinked into a larger `bin` directory.
