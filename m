From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MongoDB Tools and Go dependencies
Date: Fri, 15 May 2015 10:45:49 +0000
Message-ID: <7849.c102366437@nixpkgs.nixlore.dev>
In-Reply-To: <7849@nixpkgs.nixlore.dev>
References: <7849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7849#issuecomment-102366437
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
