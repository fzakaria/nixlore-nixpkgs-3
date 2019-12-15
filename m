From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bless: init at 0.6.2
Date: Sun, 15 Dec 2019 13:57:10 +0000
Message-ID: <75670.c565812111@nixpkgs.nixlore.dev>
In-Reply-To: <75670@nixpkgs.nixlore.dev>
References: <75670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75670#issuecomment-565812111
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ook, I was already looking forward to removing gtk-sharp.

Yeah, also getting some errors:
```ShellSession
$ result/bin/bless 
result/bin/bless: line 3: mono: command not found
$ nix run -f '<nixpkgs>' mono -c result/bin/bless

Unhandled Exception:
System.TypeLoadException: Could not load type of field 'BlessMain:DataViewBox' (0) due to: Could not load file or assembly 'gtk-sharp, Version=2.12.0.0, Culture=neutral, PublicKeyToken=35e10195dab3c99f' or one of its dependencies.
[ERROR] FATAL UNHANDLED EXCEPTION: System.TypeLoadException: Could not load type of field 'BlessMain:DataViewBox' (0) due to: Could not load file or assembly 'gtk-sharp, Version=2.12.0.0, Culture=neutral, PublicKeyToken=35e10195dab3c99f' or one of its dependencies.
```
