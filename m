From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc - statically linked closure-size
Date: Wed, 12 Feb 2020 11:27:42 +0000
Message-ID: <34376.c585161829@nixpkgs.nixlore.dev>
In-Reply-To: <34376@nixpkgs.nixlore.dev>
References: <34376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34376#issuecomment-585161829
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm you need now `dontStrip = false` otherwise it segfaults in newer versions. I have a pandoc-bin in my [NUR](https://github.com/Mic92/nur-packages/) repository:

```
$ nix-shell -p nur.repos.mic92.pandoc-bin
```
