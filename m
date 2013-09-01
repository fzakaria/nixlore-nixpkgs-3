From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager: on some setups, dbus-launch needs to be exported
Date: Sun, 01 Sep 2013 11:14:53 +0000
Message-ID: <894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/894
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[root@localhosted:/var/log]# networkmanagement_configshell --type="802-11-wireless" create
QDBusConnection: session D-Bus connection created before QCoreApplication. Application may misbehave.
networkmanagement_configshell(1939): KUniqueApplication: Cannot find the D-Bus session server:  "Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken."

networkmanagement_configshell(1938): KUniqueApplication: Pipe closed unexpectedly.


[root@localhosted:/var/log]# export $(dbus-launch)

[root@localhosted:/var/log]# networkmanagement_configshell --type="802-11-wireless" create
QDBusConnection: session D-Bus connection created before QCoreApplication. Application may misbehave.
QDBusConnection: session D-Bus connection created before QCoreApplication. Application may misbehave.
networkmanagement_configshell(2033)/Network Management (ui) WirelessPreferences::WirelessPreferences: Could not find deviceUni or AP UNI in args: (QVariant(QString, "{0cb5ff61-a98d-403b-9fef-80c839efd50c}") ,  QVariant(QString, "") )  
Connecting to deprecated signal QDBusConnectionInterface::serviceOwnerChanged(QString,QString,QString)
QDBusConnection: session D-Bus connection created before QCoreApplication. Application may misbehave.
QDBusConnection: session D-Bus connection created before QCoreApplication. Application may misbehave.
kbuildsycoca4 running...
networkmanagement_configshell(2033) Solid::Control::ManagerBaseNm09Private::loadBackend: Backend loaded:  "NetworkManager 0.9"
QDBusConnection: session D-Bus connection created before QCoreApplication. Application may misbehave.
QDBusConnection: session D-Bus connection created before QCoreApplication. Application may misbehave.

[root@localhosted:/var/log]#
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/894
