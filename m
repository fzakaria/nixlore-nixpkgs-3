From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shellAliases are not properly escaped (also escapeShellArg does not handle newlines)
Date: Sun, 23 Apr 2017 22:05:09 +0000
Message-ID: <25143.c296492149@nixpkgs.nixlore.dev>
In-Reply-To: <25143@nixpkgs.nixlore.dev>
References: <25143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25143#issuecomment-296492149
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann `-f` and the rest can as well be separate as long as the other side is somehow passed in as a single argument.

Basically the program needs to get these arguments in argv (one per line):

```
0: time
1: -f
2: %P (%e real, %S kernel, %U user); %Mk resident\n%F major/%R minor pfaults; %W swaps; %c invol/%w vol contexts\n%I inputs/%O outputs; %s sck sent/%r sck recv; %k signals recv
```

or 

```
0: time
1: -f%P (%e real, %S kernel, %U user); %Mk resident\n%F major/%R minor pfaults; %W swaps; %c invol/%w vol contexts\n%I inputs/%O outputs; %s sck sent/%r sck recv; %k signals recv
```

That being said I still tried your approach and it still resulted in invalid bashrc:

```
alias time='time '-f'\''%P (%e real, %S kernel, %U user); %Mk resident
%F major/%R minor pfaults; %W swaps; %c invol/%w vol contexts
%I inputs/%O outputs; %s sck sent/%r sck recv; %k signals recv'\''''
```

I also tried:

```
       time = let timeArg = "-f%P (%e real, %S kernel, %U user); %Mk resident\n%F major/%R minor pfaults; %W swaps; %c invol/%w vol contexts\n%I inputs/%O outputs; %s sck sent/%r sck recv; %k signals recv";
              in "time ${lib.escapeShellArg timeArg}";
```

which results in

```
alias time='time '-f%P (%e real, %S kernel, %U user); %Mk resident
%F major/%R minor pfaults; %W swaps; %c invol/%w vol contexts
%I inputs/%O outputs; %s sck sent/%r sck recv; %k signals recv''
```

and throws 

```
bash: /etc/bashrc: line 58: unexpected EOF while looking for matching `''
bash: /etc/bashrc: line 68: syntax error: unexpected end of file
```
