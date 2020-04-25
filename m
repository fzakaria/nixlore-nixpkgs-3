From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: two single quoted string escaping not comprehensive
Date: Sat, 25 Apr 2020 19:28:24 +0000
Message-ID: <86021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86021
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are strings that are impossible to write with the current escaping rules of two single quoted strings. For instance, how to generate the following string: `'${foo}`. You'd need to escape the dollar with two single quotes like `'''${foo}`, but because there already was one single quote before the dollar sign, the escaping breaks. As far as I understand, if there are strings that cannot be written, the escaping rules are broken. But probably I'm missing something.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86021
