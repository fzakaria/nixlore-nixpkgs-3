From: "elasticdog" <elasticdog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reloading container fails due to su not being in PATH
Date: Thu, 26 Feb 2015 23:24:57 +0000
Message-ID: <5179.c76297796@nixpkgs.nixlore.dev>
In-Reply-To: <5179@nixpkgs.nixlore.dev>
References: <5179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5179#issuecomment-76297796
X-GitHub-Login: elasticdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also seeing issues when trying to run `nixos-container update foo` due to this. I can log onto the container and run `nixos-rebuild switch` just fine, but running the update from the host fails:

```
Feb 27 00:23:44 nixos systemd[1]: Reloading Container 'foo'.
Feb 27 00:23:44 nixos container foo[17040]: nsenter: failed to execute su: No such file or directory
Feb 27 00:23:44 nixos systemd[1]: container@foo.service: control process exited, code=exited status=1
Feb 27 00:23:44 nixos systemd[1]: Reload failed for Container 'foo'.
```
