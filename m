From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 2016.11.5 -> 2017.7.1, patch fix
Date: Wed, 13 Sep 2017 09:30:51 +0000
Message-ID: <29020.c329112446@nixpkgs.nixlore.dev>
In-Reply-To: <29020@nixpkgs.nixlore.dev>
References: <29020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29020#issuecomment-329112446
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try the exception catch way, thanks for the pointer. Python `except:` is almost same as `else:`, I should never forget that.

But still, I see this as a defect in Salt itself. 
- on master node, `rsax931.py` uses `libcrypto` with API version, say, X
- `salt-ssh` copies that file to target node, which may run, for example, Ubuntu 12
- and runs that file. But `rsax931.py` finds libcrypto with API version, say Y, which doesn't have some features. And fails with some random error

And another problem, now in setup with NixOS on both master and target:
- on master node, `rsax931.py` uses `/nix/store/XXXX-libcrypto.so`
- `salt-ssh` copies that file to target node, which runs NixOS
- and runs that file. But >50% chance that `/nix/store/XXXX-libcrypto.so` file would be absent there, and real name is `/nix/store/YYYY-libcrypto.so`.

I don't know whether I should report this upstream. First example is very minor ("update libcrypto on target, what's the problem?"), and second is very Nix specific ("why should we solve your bugs?" and "why the hell would you saltify NixOS?")...
