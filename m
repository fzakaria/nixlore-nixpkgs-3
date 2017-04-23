From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shellAliases are not properly escaped (also escapeShellArg does not handle newlines)
Date: Sun, 23 Apr 2017 21:49:51 +0000
Message-ID: <25143.c296491285@nixpkgs.nixlore.dev>
In-Reply-To: <25143@nixpkgs.nixlore.dev>
References: <25143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25143#issuecomment-296491285
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU all of this

```
-f'%P (%e real, %S kernel, %U user); %Mk resident\n%F major/%R minor pfaults; %W swaps; %c invol/%w vol contexts\n%I inputs/%O outputs; %s sck sent/%r sck recv; %k signals recv';
```

is a single argument to `time`, so what I think you want is

```
time = let timeArg = "-f'%P (%e real, %S kernel, %U user); %Mk resident\n%F major/%R minor pfaults; %W swaps; %c invol/%w vol contexts\n%I inputs/%O outputs; %s sck sent/%r sck recv; %k signals recv';"
in "time ${lib.escapeShellArg timeArg}";
```
