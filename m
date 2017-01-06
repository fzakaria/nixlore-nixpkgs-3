From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] httpd module: don't create documentRoot directory if it doesn't exist
Date: Fri, 06 Jan 2017 02:21:57 +0000
Message-ID: <21703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21703
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It hides bugs and do you ever actually want to serve up an empty directory? It was pretty confusing to me when it tried to write into a read-only store path because I accidentally pointed it to the wrong store path.

See #21684 for more discussion.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21703
base-commit: 2a57c1e60f3cfa4342e283e965cf016f7b44bd04
