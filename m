From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 16.09
Date: Mon, 12 Sep 2016 20:01:07 +0000
Message-ID: <18209.c246472782@nixpkgs.nixlore.dev>
In-Reply-To: <18209@nixpkgs.nixlore.dev>
References: <18209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18209#issuecomment-246472782
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Oh, the QT setup-hooks register pre/post configure hooks that must run?

Any way, thanks! This seems to be sufficient:

```
configurePhase = ''
  runHook preConfigure
  runHook postConfigure
'';
```
