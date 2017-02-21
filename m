From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: subversion-1.9.5 build failure against libressl (serf error)
Date: Tue, 21 Feb 2017 22:04:17 +0000
Message-ID: <23056.c281496555@nixpkgs.nixlore.dev>
In-Reply-To: <23056@nixpkgs.nixlore.dev>
References: <23056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23056#issuecomment-281496555
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Serf fails to link with libressl, either (what I am doing):
```
serf = pkgs.serf.override {
  openssl = pkgs.openssl_1_0_2
}
```
Or you'll probably have to find a patch to fix serf <-> libressl compatibility or open a bug upstream. I think we'll gladly accept something to fix that but we cannot ensure everything builds with every possibly overridden dependency, sorry..
