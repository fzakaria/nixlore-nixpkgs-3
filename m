From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx needs to me manually restarted on cert changes
Date: Tue, 06 Dec 2016 16:02:58 +0000
Message-ID: <20947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20947
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When something with the certificates changes (e.g. they go from non-valid to valid) at a system switch, `nginx.service` is restarted at that system switch, but one has to manually restart it again afterwards to make it service the new certificates.

There seems to be a dependency on an other service that is restarted afterwards.

cc @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20947
