From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventstore: 4.1.0 -> 4.1.1
Date: Mon, 07 May 2018 12:49:23 +0000
Message-ID: <40112.c387054007@nixpkgs.nixlore.dev>
In-Reply-To: <40112@nixpkgs.nixlore.dev>
References: <40112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40112#issuecomment-387054007
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently get:
```
Unhandled Exception:
System.TypeInitializationException: The type initializer for 'System.Console' threw an exception. ---> System.TypeInitializationException: The type initializer for 'System.ConsoleDriver' threw an exception. --->
System.Exception: Magic number is wrong: 542
  at System.TermInfoReader.ReadHeader (System.Byte[] buffer, System.Int32& position) [0x0002b] in <7eb7eae4ee6347c2a517b26ca3918ed8>:0
  at System.TermInfoReader..ctor (System.String term, System.String filename) [0x00065] in <7eb7eae4ee6347c2a517b26ca3918ed8>:0
  at System.TermInfoDriver..ctor (System.String term) [0x00058] in <7eb7eae4ee6347c2a517b26ca3918ed8>:0
  at System.ConsoleDriver.CreateTermInfoDriver (System.String term) [0x00000] in <7eb7eae4ee6347c2a517b26ca3918ed8>:0
  at System.ConsoleDriver..cctor () [0x00062] in <7eb7eae4ee6347c2a517b26ca3918ed8>:0
   --- End of inner exception stack trace ---
  at System.Console.SetupStreams (System.Text.Encoding inputEncoding, System.Text.Encoding outputEncoding) [0x0000a] in <7eb7eae4ee6347c2a517b26ca3918ed8>:0
  at System.Console..cctor () [0x000a8] in <7eb7eae4ee6347c2a517b26ca3918ed8>:0
   --- End of inner exception stack trace ---
  at EventStore.ClusterNode.Program.Main (System.String[] args) [0x00018] in <c2a2594c29784e0688544358d16f481c>:0
[ERROR] FATAL UNHANDLED EXCEPTION: System.TypeInitializationException: The type initializer for 'System.Console' threw an exception. ---> System.TypeInitializationException: The type initializer for 'System.ConsoleDriver' threw an exception. ---> System.Exception: Magic number is wrong: 542
  at System.TermInfoReader.ReadHeader (System.Byte[] buffer, System.Int32& position) [0x0002b] in <7eb7eae4ee6347c2a517b26ca3918ed8>:0
  at System.TermInfoReader..ctor (System.String term, System.String filename) [0x00065] in <7eb7eae4ee6347c2a517b26ca3918ed8>:0
  at System.TermInfoDriver..ctor (System.String term) [0x00058] in <7eb7eae4ee6347c2a517b26ca3918ed8>:0
  at System.ConsoleDriver.CreateTermInfoDriver (System.String term) [0x00000] in <7eb7eae4ee6347c2a517b26ca3918ed8>:0
  at System.ConsoleDriver..cctor () [0x00062] in <7eb7eae4ee6347c2a517b26ca3918ed8>:0
   --- End of inner exception stack trace ---
  at System.Console.SetupStreams (System.Text.Encoding inputEncoding, System.Text.Encoding outputEncoding) [0x0000a] in <7eb7eae4ee6347c2a517b26ca3918ed8>:0
  at System.Console..cctor () [0x000a8] in <7eb7eae4ee6347c2a517b26ca3918ed8>:0
   --- End of inner exception stack trace ---
  at EventStore.ClusterNode.Program.Main (System.String[] args) [0x00018] in <c2a2594c29784e0688544358d16f481c>:0
```
when running `/nix/store/4wbgv0x3xw8dycjxkffvagb49s2xkp12-EventStore-4.1.1/bin/clusternode`.
This might be fixed by a newer mono version.
