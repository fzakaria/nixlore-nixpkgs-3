From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openvpn service waits a long time and fails
Date: Tue, 05 May 2015 14:07:25 +0000
Message-ID: <7703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7703
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So openvpn has been patched to use sd_notify, and the systemd service to be Type=notify. However it doesn't seem to work. systemctl start just hangs until the timeout occurs for the notify event, and it marks the unit as failed, although openvpn started successfully.

Looking at processes, it seems like it's asking for some kind of systemd password, I don't know why...

For now I'm using `Type=simple`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7703
