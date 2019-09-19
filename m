From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem using SWT with
Date: Thu, 19 Sep 2019 17:15:58 +0000
Message-ID: <30826.c533226324@nixpkgs.nixlore.dev>
In-Reply-To: <30826@nixpkgs.nixlore.dev>
References: <30826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30826#issuecomment-533226324
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bbarker 

Here's the solution:
```bash
$ java -Djava.library.path=/nix/store/x0a0zfj8shw2fdy4drzyaf4bw9qyc597-swt-4.5/lib -cp "target/openaudible-jar-with-dependencies.jar:/nix/store/x0a0zfj8shw2fdy4drzyaf4bw9qyc597-swt-4.5/jars/swt.jar" org.openaudible.desktop.Application
```

An example can be found here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/p2p/vuze/default.nix

I guess this should/can be closed.
