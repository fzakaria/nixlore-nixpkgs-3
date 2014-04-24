From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: systemd couldn't unmount NFS mount
Date: Thu, 24 Apr 2014 21:44:38 +0000
Message-ID: <2377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2377
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to reboot my machine and systemd became stuck trying to unmount an NFS mount (or at least, it was taking much longer than it should).

It seems that the NetworkManager service was stopped before the filesystem was unmounted. Since it was a network filesystem, probably it was trying but was unable to communicate with the server.

I'm guessing this could potentially cause data loss if there was unwritten data still sitting in the client's buffers...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2377
