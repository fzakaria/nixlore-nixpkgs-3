From: "sjagoe" <sjagoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update SHA256 for hplip plugin
Date: Fri, 15 May 2015 16:54:07 +0000
Message-ID: <7850.c102457837@nixpkgs.nixlore.dev>
In-Reply-To: <7850@nixpkgs.nixlore.dev>
References: <7850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7850#issuecomment-102457837
X-GitHub-Login: sjagoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what has changed, but the file signature does verify. Assuming `A59047B9` is the correct key to verify the signature with.
```
$ nix-prefetch-url http://www.openprinting.org/download/printdriver/auxfiles/HP/plugins/hplip-3.15.2-plugin.run
path is ‘/nix/store/ggslrgd3kx6rg3iv1c0imagi8rmyfvzs-hplip-3.15.2-plugin.run’
1pzxv9yway1x1m5grz6042p54ldh7jcgv4qrkjhlcb4vr9plwql9
$ curl -O http://www.openprinting.org/download/printdriver/auxfiles/HP/plugins/hplip-3.15.2-plugin.run.asc
$ gpg2 --verify hplip-3.15.2-plugin.run.asc /nix/store/ggslrgd3kx6rg3iv1c0imagi8rmyfvzs-hplip-3.15.2-plugin.run
gpg: Signature made Wed 15 Apr 2015 09:20:42 AM BST using DSA key ID A59047B9
gpg: Good signature from "HPLIP (HP Linux Imaging and Printing) <hplip@hp.com>" [unknown]
```
I notice that the hplip 3.15.2 release was February 2, but the files are updated on May 4 (which is after the 3.15.4 release).
