From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snapper miss its bash completion
Date: Fri, 18 Dec 2026 19:50:45 +0000
Message-ID: <213993.c7851631253@nixpkgs.nixlore.dev>
In-Reply-To: <213993@nixpkgs.nixlore.dev>
References: <213993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213993#issuecomment-7851631253
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Completions seem to work properly now.

With snapper installed:
```console
$ complete -p snapper
complete -F _snapper snapper
$ complete -p snbk
complete -F _snbk snbk
```

In a nixpkgs worktree:
```console
$ nix build --file . snapper && tree result/share/bash-completion/
result/share/bash-completion/
└── completions
    ├── snapper
    └── snbk
```
