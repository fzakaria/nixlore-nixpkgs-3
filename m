From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken swraid boot/shutdown sequence
Date: Thu, 05 May 2016 11:44:03 +0000
Message-ID: <15226.c217133556@nixpkgs.nixlore.dev>
In-Reply-To: <15226@nixpkgs.nixlore.dev>
References: <15226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15226#issuecomment-217133556
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A way to match kernel processes is to check for process group 0 and we already should have procfs available at that stage, so it could work with something like this:

``` shell
kill -9 $(for pid in $(pgrep -v -f @); do [ "$(cut -d' ' -f5 "/proc/$pid/stat")" -ne 0 ] || continue; echo "$pid"; done)
```
