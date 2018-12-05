From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra-ura: init at 407
Date: Wed, 05 Dec 2018 01:37:31 +0000
Message-ID: <51530.c444325513@nixpkgs.nixlore.dev>
In-Reply-To: <51530@nixpkgs.nixlore.dev>
References: <51530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51530#issuecomment-444325513
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, while this builds fine, this does not run properly on openSUSE Tumbleweed, it crashes on start up with the error:
```bash
exception inside UnhandledException handler: The type initializer for 'System.Console' threw an exception.

[ERROR] FATAL UNHANDLED EXCEPTION: System.TypeInitializationException: The type initializer for 'System.Console' threw an exception. ---> System.TypeInitializationException: The type initializer for 'System.ConsoleDriver' threw an exception. ---> System.Exception: Magic number is wrong: 542
  at System.TermInfoReader.ReadHeader (System.Byte[] buffer, System.Int32& position) [0x0008d] in /build/mono-5.8.0.108/mcs/class/corlib/System/TermInfoReader.cs:134 
  at System.TermInfoReader..ctor (System.String term, System.String filename) [0x0005f] in /build/mono-5.8.0.108/mcs/class/corlib/System/TermInfoReader.cs:97 
  at System.TermInfoDriver..ctor (System.String term) [0x00055] in /build/mono-5.8.0.108/mcs/class/corlib/System/TermInfoDriver.cs:164 
  at System.ConsoleDriver.CreateTermInfoDriver (System.String term) [0x00000] in /build/mono-5.8.0.108/mcs/class/corlib/System/ConsoleDriver.cs:73 
  at System.ConsoleDriver..cctor () [0x0004d] in /build/mono-5.8.0.108/mcs/class/corlib/System/ConsoleDriver.cs:57 
   --- End of inner exception stack trace ---
  at System.Console.SetupStreams (System.Text.Encoding inputEncoding, System.Text.Encoding outputEncoding) [0x00000] in /build/mono-5.8.0.108/mcs/class/corlib/System/Console.cs:136 
  at System.Console..cctor () [0x0008e] in /build/mono-5.8.0.108/mcs/class/corlib/System/Console.cs:130 
   --- End of inner exception stack trace ---
  at OpenRA.ExceptionHandler.HandleFatalError (System.Exception ex) [0x0019c] in <3aae6d275d964adeb94a473301fdd340>:0 
  at OpenRA.Program.<Main>m__0 (System.Object _, System.UnhandledExceptionEventArgs e) [0x00006] in <3aae6d275d964adeb94a473301fdd340>:0 
```
