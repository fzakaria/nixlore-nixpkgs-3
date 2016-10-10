From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proposal: use netcat-openbsd as default netcat and remove netcat as a default package
Date: Mon, 10 Oct 2016 02:29:45 +0000
Message-ID: <19411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19411
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for switching over to BSD netcat is that the GNU netcat does not support IPv6. I found this very surprising because it would dial on IPv4 localhost while my application was listening on IPv6 localhost.

Also, I don't think this should be a default package because I don't think anything else that is default depends on it. If anyone wants it, they can easily install it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19411
