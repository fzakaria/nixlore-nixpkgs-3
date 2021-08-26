From: "kcghost" <kcghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service request: Signal DBus Service
Date: Thu, 26 Aug 2021 17:18:51 +0000
Message-ID: <62102.c906596246@nixpkgs.nixlore.dev>
In-Reply-To: <62102@nixpkgs.nixlore.dev>
References: <62102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62102#issuecomment-906596246
X-GitHub-Login: kcghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is important to me!

It would be nice if this functionality worked out of the box. I'm not certain how to manually start the daemon either. There might be a new issue since this was last discussed? I get the following error:
```
signal-cli -u +(phone_number) daemon
ERROR DaemonCommand - Dbus command failed
org.freedesktop.dbus.exceptions.DBusException: Failed to connect to bus: Failed to auth
	at org.freedesktop.dbus.connections.AbstractConnection.<init>(AbstractConnection.java:166)
	at org.freedesktop.dbus.connections.impl.DBusConnection.<init>(DBusConnection.java:334)
	at org.freedesktop.dbus.connections.impl.DBusConnection.getConnection(DBusConnection.java:149)
	at org.freedesktop.dbus.connections.impl.DBusConnection.getConnection(DBusConnection.java:169)
	at org.freedesktop.dbus.connections.impl.DBusConnection.getConnection(DBusConnection.java:228)
	at org.freedesktop.dbus.connections.impl.DBusConnection.getConnection(DBusConnection.java:184)
	at org.asamk.signal.commands.DaemonCommand.handleCommand(DaemonCommand.java:66)
	at org.asamk.signal.App.handleLocalCommand(App.java:204)
	at org.asamk.signal.App.init(App.java:164)
	at org.asamk.signal.Main.main(Main.java:49)
Caused by: java.io.IOException: Failed to auth
	at org.freedesktop.dbus.connections.transports.AbstractTransport.authenticate(AbstractTransport.java:114)
	at org.freedesktop.dbus.connections.transports.UnixSocketTransport.connect(UnixSocketTransport.java:69)
	at org.freedesktop.dbus.connections.transports.TransportFactory.createTransport(TransportFactory.java:44)
	at org.freedesktop.dbus.connections.AbstractConnection.<init>(AbstractConnection.java:161)
	... 9 more
Dbus command failed
```
