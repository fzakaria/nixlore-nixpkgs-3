From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sddm : QtQuick is not installed
Date: Mon, 04 Jan 2016 12:39:40 +0000
Message-ID: <12132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12132
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I use `services.xserver.displayManager.sddm.enable = true;`
sddm appears to start but a white screen appears and nothing more.
According to journalctl - module "QtQuick" is not installed. I see this message :

`sddm-greeter[896]: file:///nix/store/rdrx7fr26c2rz3hamkfw1f59skxdd552-sddm-0.13.0/share/sddm/themes/maui/Main.qml:26:1: module "QtQuick" is not installed 
                                              import QtQuick 2.0`

A quick google search for sddm white screen results in https://github.com/sddm/sddm/issues/262#issuecomment-54749222 and indicates a QtQuick version 2.2 import issue.

Other entries in journalctl which may or may not be relevant are :
*sddm-helper[896]: Could not open stderr to ".xsession-errors"
*sddm[635]: Greeter session started successfully
*sddm-greeter[896]: Socket error:  "QLocalSocket::connectToServer: Invalid name"
*sddm-greeter[896]: Cannot connect to the daemon - is it running?
*sddm-greeter[896]: file:///nix/store/rdrx7fr26c2rz3hamkfw1f59skxdd552-sddm-0.13.0/share/sddm/themes/maui/Main.qml:26:1: module "QtQuick" is not installed 
                                              import QtQuick 2.0
*sddm-greeter[896]: Adding view for "DFP9" QRect(0,0 1920x1080)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12132
