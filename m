From: "kontrafiktion" <kontrafiktion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install nix on Darwin
Date: Wed, 26 Aug 2015 21:07:33 +0000
Message-ID: <9215.c135170667@nixpkgs.nixlore.dev>
In-Reply-To: <9215@nixpkgs.nixlore.dev>
References: <9215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9215#issuecomment-135170667
X-GitHub-Login: kontrafiktion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

have you checked out your /usr/lib/ directory, esp.:

```
ls -al /usr/lib/libSystem*
stat /usr/lib/libSystem.B.dylib
otool -L /usr/lib/libSystem.B.dylib
```

because the error seems to claim that this file could not be `stat`ed
