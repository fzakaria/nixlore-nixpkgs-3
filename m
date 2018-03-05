From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/options: teach showOptions about funny option names
Date: Mon, 05 Mar 2018 14:59:46 +0000
Message-ID: <36344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36344
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Handle the case where options have funny symbols inside of them.

Example:

If I reference the following attribute without it being defined:

    security.acme.certs."example.com".webroot

I now get the error:

    The option `security.acme.certs."example.com".webroot' is used but
    not defined.

where before I got:

    The option `security.acme.certs.example.com.webroot' is used but
    not defined.

which is not true.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36344
base-commit: 830ccafedc6d3b0d51429b0c68c8b76ff9cadff4
