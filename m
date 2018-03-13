From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt*: Failing builds with nix-build, success in nix-shell
Date: Tue, 13 Mar 2018 11:38:44 +0000
Message-ID: <36903.c372636264@nixpkgs.nixlore.dev>
In-Reply-To: <36903@nixpkgs.nixlore.dev>
References: <36903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36903#issuecomment-372636264
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I've tried busybox:
```
$ /nix/store/6mn4895gsmmnz3ayf5br4cbkik8xnb33-busybox-1.28.1/bin/sh -c "command -v moc"
/nix/store/gfnlb4vixsnlzh0s429c7nk247zf3xni-qtbase-5.10.1-dev/bin/moc
```
and bash:
```
$ /nix/store/d35bzzf17lnmx52bgys6m4h4xai3i869-bash-4.4-p12/bin/sh -c "command -v moc"
/nix/store/w68c6s4vmhamcpj5bnm7gs8w6imn9igl-qtbase-5.10.1-dev/bin/moc
```
both should work just fine.

I'm not sure how to check which shell is in `nix-build`, but in `nix-shell` it's bash.
