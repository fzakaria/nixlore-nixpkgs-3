From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] red: init at 0.6.3
Date: Wed, 16 Aug 2017 12:24:33 +0000
Message-ID: <28147.c322753920@nixpkgs.nixlore.dev>
In-Reply-To: <28147@nixpkgs.nixlore.dev>
References: <28147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28147#issuecomment-322753920
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please remove the prefix `/usr`. Otherwise `bin` will not be in the `$PATH` of the user and
the command `red` cannot be reached:

```
$ find /nix/store/f7d4ggkjyb06fspd9kaj7q854ssm317j-red-v0.6.3/usr/
/nix/store/f7d4ggkjyb06fspd9kaj7q854ssm317j-red-v0.6.3/usr/
/nix/store/f7d4ggkjyb06fspd9kaj7q854ssm317j-red-v0.6.3/usr/bin
/nix/store/f7d4ggkjyb06fspd9kaj7q854ssm317j-red-v0.6.3/usr/bin/red
/nix/store/f7d4ggkjyb06fspd9kaj7q854ssm317j-red-v0.6.3/usr/share
/nix/store/f7d4ggkjyb06fspd9kaj7q854ssm317j-red-v0.6.3/usr/share/licenses
/nix/store/f7d4ggkjyb06fspd9kaj7q854ssm317j-red-v0.6.3/usr/share/licenses/red-v0.6.3
/nix/store/f7d4ggkjyb06fspd9kaj7q854ssm317j-red-v0.6.3/usr/share/licenses/red-v0.6.3/BSL-License.txt
/nix/store/f7d4ggkjyb06fspd9kaj7q854ssm317j-red-v0.6.3/usr/share/licenses/red-v0.6.3/BSD-3-License.txt
/nix/store/f7d4ggkjyb06fspd9kaj7q854ssm317j-red-v0.6.3/usr/share/doc
/nix/store/f7d4ggkjyb06fspd9kaj7q854ssm317j-red-v0.6.3/usr/share/doc/red-v0.6.3
/nix/store/f7d4ggkjyb06fspd9kaj7q854ssm317j-red-v0.6.3/usr/share/doc/red-v0.6.3/red-system-specs.html
/nix/store/f7d4ggkjyb06fspd9kaj7q854ssm317j-red-v0.6.3/usr/share/doc/red-v0.6.3/red-system-quick-test.html
```
