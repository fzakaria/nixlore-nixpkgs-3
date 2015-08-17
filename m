From: "fowlay" <fowlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: remmina not usable as NX client
Date: Mon, 17 Aug 2015 19:28:19 +0000
Message-ID: <9303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9303
X-GitHub-Login: fowlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to use 'remmina' as a client towards a legacy NX server. Using remmina as a legacy NX client does work on other platforms, e g Ubuntu 14.04.

My Nix version is 1.9. Here is what happens:

Starting remmina-1.0.0 succeeds, a GUI comes up and I get the following progress messages in the console (NX is mentioned which makes hope rise):

Remmina plugin GKEYRING (type=Secret) registered.
NX: detected keyboard type pc105/se
Remmina plugin NX (type=Protocol) registered.
Remmina plugin XDMCP (type=Protocol) registered.
Remmina plugin VNC (type=Protocol) registered.
Remmina plugin VNCI (type=Protocol) registered.
Remmina plugin RDP (type=Protocol) registered.
Remmina plugin RDPF (type=File) registered.
Remmina plugin RDPS (type=Preference) registered.
Remmina plugin SFTP (type=Protocol) registered.

Creating a connection (Connection->New) works. I give the connection a name, set the Protocol to NX and specify Server as host:port.

Menu-clicking the connection and selecting Connect works. I enter username and password and I get an "NX Sessions" window. In this window I can see my existing session (previously started from a different NX client).

However, clicking Restore does not work. I get a pop-up saying

Failed to execute child process "nxproxy" (No such file or directory)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9303
