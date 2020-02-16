From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mps-youtube: 0.2.8 -> unstable-2020-01-28
Date: Sun, 16 Feb 2020 17:55:24 +0000
Message-ID: <80269.c586734037@nixpkgs.nixlore.dev>
In-Reply-To: <80269@nixpkgs.nixlore.dev>
References: <80269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80269#issuecomment-586734037
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works on my side (it feels weird to say this when using NixOS):
```bash
$ grep completer /nix/store/d3yrji9kp1kn2jvnb056wlkz60k8503d-python3.7-mps-youtube-unstable-2020-01-28                                                                                Sun 16 Feb 2020 06:52:34 PM CET
/nix/store/d3yrji9kp1kn2jvnb056wlkz60k8503d-python3.7-mps-youtube-unstable-2020-01-28/lib/python3.7/site-packages/mps_youtube/main.py
34:completer = None
39:    completer = util.CommandCompleter()
41:    readline.set_completer(completer.complete_command)
42:    readline.set_completer_delims('')

/nix/store/d3yrji9kp1kn2jvnb056wlkz60k8503d-python3.7-mps-youtube-unstable-2020-01-28/lib/python3.7/site-packages/mps_youtube/commands/__init__.py
5:from ..main import completer
28:        completer.add_cmd(command)
```

`completer` is well defined inside `main` module.
