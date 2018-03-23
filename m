From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing kdesu
Date: Fri, 23 Mar 2018 11:06:41 +0000
Message-ID: <28426.c375625006@nixpkgs.nixlore.dev>
In-Reply-To: <28426@nixpkgs.nixlore.dev>
References: <28426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28426#issuecomment-375625006
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@therealpxc, this actually launches kdesu, yes:

> `$(nix-build '<nixpkgs>' -A kde-cli-tools --no-out-link)/lib/libexec/kf5/kdesu`

but even then it fails with the following console output:
```
org.kde.kdesu: Daemon not safe (not sgid), not using it.
```
@cx405, hmm interesting, how does one explicitly run an app as root in that case?
