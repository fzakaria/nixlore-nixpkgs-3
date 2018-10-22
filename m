From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jackett: 0.10.304 -> 0.10.365
Date: Mon, 22 Oct 2018 13:33:40 +0000
Message-ID: <48821.c431837095@nixpkgs.nixlore.dev>
In-Reply-To: <48821@nixpkgs.nixlore.dev>
References: <48821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48821#issuecomment-431837095
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you also add to the wrapper to work-around the mono bug?
```
--set TERM "xterm"
```
```console
$ Jackett
Unhandled Exception:
System.TypeInitializationException: The type initializer for 'System.Console' threw an exception. ---> System.Ty
peInitializationException: The type initializer for 'System.ConsoleDriver' threw an exception. ---> System.Excep
tion: Magic number is wrong: 542
  at System.TermInfoReader.ReadHeader (System.Byte[] buffer, System.Int32& position) [0x00028] in <e5c02814e3c34
fcca1c8854c186e5844>:0
  at System.TermInfoReader..ctor (System.String term, System.String filename) [0x0005f] in <e5c02814e3c34fcca1c8
854c186e5844>:0
  at System.TermInfoDriver..ctor (System.String term) [0x00055] in <e5c02814e3c34fcca1c8854c186e5844>:0
  at System.ConsoleDriver.CreateTermInfoDriver (System.String term) [0x00000] in <e5c02814e3c34fcca1c8854c186e58
44>:0
  at System.ConsoleDriver..cctor () [0x0004d] in <e5c02814e3c34fcca1c8854c186e5844>:0
...
```
