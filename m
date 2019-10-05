From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS Printers not found in GTK applications
Date: Sat, 05 Oct 2019 03:10:24 +0000
Message-ID: <69559.c538611171@nixpkgs.nixlore.dev>
In-Reply-To: <69559@nixpkgs.nixlore.dev>
References: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-538611171
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@noneucat Can you paste `nix run nixpkgs.nix-info -c nix-info -m`?

Are you using the configuration mentioned in the issue?
This would actually be an issue with the `system-config-printer` application.
So are you using `programs.system-config-printer.enable`? Which I believe is the GUI program that also provides the service for other applications for printing. It would also be best to limit tests to that program since `evince` and `firefox` are just interacting with it over DBus.

To get the proper info from DBus you can maybe do
```
 dbus-monitor --session "interface='org.fedoraproject.Config.Printing'"
```
while you interact with it for some info.

The original report here said
```
Notice the print dialog has no options to print
```

So you've established there's no options in here?
![Screenshot from 2019-10-04 23 08 44](https://user-images.githubusercontent.com/28888242/66249043-f13d0a80-e6fb-11e9-83e8-bfb486a76885.png)
