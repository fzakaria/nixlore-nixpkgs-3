From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Service request: Signal DBus Service
Date: Sun, 26 May 2019 23:15:31 +0000
Message-ID: <62102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62102
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As described on the [signal-cli Wiki](https://github.com/AsamK/signal-cli/wiki/DBus-service).

> signal-cli can run in daemon mode and provides an experimental dbus interface.

This specifically requires `jni/unix-java.so`, and requires a separate user and a configuration file.

The suggested manual process goes something like this:
```
cp data/org.asamk.Signal.conf /etc/dbus-1/system.d/
cp data/org.asamk.Signal.service /usr/share/dbus-1/system-services/
cp data/signal.service /etc/systemd/system/
sed -i -e "s|%dir%|<INSERT_INSTALL_PATH>|" -e "s|%number%|<INSERT_YOUR_NUMBER>|" /etc/systemd/system/signal.service
systemctl daemon-reload
systemctl enable signal.service
systemctl reload dbus.service
```
But it would be nice to have it packaged up as a Nix service.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62102
