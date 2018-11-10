From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: container with privateNetwork fails to start if name is too long
Date: Sat, 10 Nov 2018 10:57:25 +0000
Message-ID: <38509.c437575662@nixpkgs.nixlore.dev>
In-Reply-To: <38509@nixpkgs.nixlore.dev>
References: <38509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38509#issuecomment-437575662
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an "easy" fix that we can do.

`veth-` pair names get truncated to `11` characters, so we can just add to the nixos module
that the `veth-` name is just `take 11 name` 

However, this will still have the issue that if two containers have the same name, except for the last character (say `consul-master-1` and `consul-master-2`), then systemd will fail to allocate a `veth` pair for the second container, because the yshare the same `veth` name... 

To get around this, we can add an assertion that container names are never longer than `11`, however
that is not ideal... I would prefer if this is fixed upstream as well, which I filed an issue for:
 https://github.com/systemd/systemd/issues/10721


What I'm going to do is now change the NixOS module to limit names to 11 characters, and wait for upstream systemd to fix this.   Does this sound ok to you? @yorickvP @spiderbit ?
