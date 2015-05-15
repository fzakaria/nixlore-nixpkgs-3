From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Mongo tools
Date: Fri, 15 May 2015 10:43:23 +0000
Message-ID: <7836.c102366048@nixpkgs.nixlore.dev>
In-Reply-To: <7836@nixpkgs.nixlore.dev>
References: <7836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7836#issuecomment-102366048
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  buildPhase = ''
    for i in bsondump mongostat mongofiles mongoexport mongoimport mongorestore mongodump mongotop mongooplog; do
      echo Building $i
      go build -o go/bin/$i go/src/${goPackagePath}/$i/main/$i.go
    done
  '';
```
