From: "inigomartinez" <inigomartinez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion 2.9 breaks packages installing custom completions
Date: Thu, 07 Nov 2019 09:38:32 +0000
Message-ID: <71662.c551000846@nixpkgs.nixlore.dev>
In-Reply-To: <71662@nixpkgs.nixlore.dev>
References: <71662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71662#issuecomment-551000846
X-GitHub-Login: inigomartinez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing it. I tried it locally and it seems to be correct. This is how `bash-completion.pc` is generated in upstream:

```
prefix=/usr/local
compatdir=/usr/local/etc/bash_completion.d
completionsdir=/usr/local/share/bash-completion/completions
helpersdir=/usr/local/share/bash-completion/helpers

Name: bash-completion
Description: programmable completion for the bash shell
URL: https://github.com/scop/bash-completion
Version: 2.9
```

And this is the resulting file after the change:

```
prefix=/usr/local
datadir=/usr/local/share
sysconfdir=/usr/local/etc

compatdir=${sysconfdir}/bash_completion.d
completionsdir=${datadir}/bash-completion/completions
helpersdir=${datadir}/bash-completion/helpers

Name: bash-completion
Description: programmable completion for the bash shell
URL: https://github.com/scop/bash-completion
Version: 2.9
```

Thanks to this, anyone can override `datadir` and `sysconfdir` to avoid the installation on directories without write permission. (This can also be done overriding `prefix` that is present in the file, but that would hardcode the `datadir` and `sysconfdir` directories under `prefix`).

I hope I haven't overlooked something so, please feel free to make any suggestion.
