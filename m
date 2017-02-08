From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "How to install NixOS from Linux" instructions don't work
Date: Wed, 08 Feb 2017 02:02:40 +0000
Message-ID: <14680.c278206723@nixpkgs.nixlore.dev>
In-Reply-To: <14680@nixpkgs.nixlore.dev>
References: <14680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14680#issuecomment-278206723
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typically you'd also do
```sh
for i in $(seq 1 $numberOfBuildUsers) ; do
  useradd --system -d /var/empty -s $nologin -g $nixbuildGroup nixbld$i
done
```
or something to add the build users. In this case you probably only need one.
