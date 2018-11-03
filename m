From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: consul service: Use Type=notify
Date: Sat, 03 Nov 2018 20:16:53 +0000
Message-ID: <49706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49706
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extracted from https://github.com/NixOS/nixpkgs/pull/49165#issuecomment-434756712:

* [ ]  Set Type=notify on the systemd unit. Apparently this is supported. 

> When running under systemd on Linux, Consul notifies systemd by sending READY=1 to the $NOTIFY_SOCKET when a LAN join has completed. For this either the join or retry_join option has to be set and the service definition file has to have Type=notify set.
https://www.consul.io/docs/agent/basics.html#running-an-agent

This will improve detection on when consul is actually up.

CC @arianvp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49706
