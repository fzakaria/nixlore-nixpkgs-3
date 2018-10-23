From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensc: 0.18.0 -> 0.19.0
Date: Tue, 23 Oct 2018 08:43:09 +0000
Message-ID: <48813.c432153973@nixpkgs.nixlore.dev>
In-Reply-To: <48813@nixpkgs.nixlore.dev>
References: <48813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48813#issuecomment-432153973
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be possible to set `--with-completiondir=` in `configureFlags`: https://github.com/OpenSC/OpenSC/blob/1f06a76b1adc0dcb40bddc3868bdccf273f7c8ab/configure.ac#L273
 
to fix:

```
/nix/store/5s4072bfj6q40mhw5hgb8y4lbmgwrbga-coreutils-8.30/bin/mkdir: cannot create directory '/etc/bash_completion.d': Permission denied
```
