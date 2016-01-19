From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replace /usr/bin/env with env-friendly
Date: Tue, 19 Jan 2016 14:45:48 +0000
Message-ID: <12474.c172874187@nixpkgs.nixlore.dev>
In-Reply-To: <12474@nixpkgs.nixlore.dev>
References: <12474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12474#issuecomment-172874187
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Paraphrasing @peti:
If packages rely on `/usr/bin/env` being the GNU coreutils version, then they are broken and should be fixed. That path exists solely for NixOS users who want to write portable scripts that need to call, say bash, but in a way that works on non-NixOS machines, too, i.e.:

```
#! /usr/bin/env bash
```
