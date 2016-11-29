From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updated rustBeta & rustNightly; renamed rustUnstable to rustNightly
Date: Tue, 29 Nov 2016 16:20:18 +0000
Message-ID: <20780.c263617889@nixpkgs.nixlore.dev>
In-Reply-To: <20780@nixpkgs.nixlore.dev>
References: <20780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20780#issuecomment-263617889
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you were too fast, here is the code you wanted to have:

```
  platform = 
    if stdenv.system == "i686-linux"
      then "i686-unknown-linux-gnu"
    else if stdenv.system == "x86_64-linux" 
      then "x86_64-unknown-linux-gnu"
    else abort "missing boostrap url for platform ${stdenv.system}";

  bootstrapHash =
    if stdenv.system == "i686-linux"
      then "0c1ym0pr6j9ymskdqhsy0c3llky3s5azs9wls1h6spcisjfn9qc3"
    else if stdenv.system == "x86_64-linux"
      then "1hsvf1vj18fqxkqw8jhnwahhk2q5xcl5396czr034fphmp5n4haw"
    else throw "missing boostrap hash for platform ${stdenv.system}";
```
