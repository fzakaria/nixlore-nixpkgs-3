From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The configuration.nix man page requires very wide terminals
Date: Wed, 15 Oct 2014 08:03:10 +0000
Message-ID: <4538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4538
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a 90-column terminal (half my screen width), "man configuration.nix" fills the screen with stderr warnings, that break completely the 'less' painting of the terminal. Lines are like this:
   <standard input>:10480: warning [p 2, 163.7i]: can't break line

I think it's related to the very long strings of nix file names. In MySQL they got this problem, and they managed to use some docbook tags that improved that: http://bugs.mysql.com/bug.php?id=45484

They say: "After further investigation, I think the source of the problem is that <entry> is subject to "pernicious mixed content." By wrapping the affected cell within <para> tags, better word wrapping occurs and improves the man page output."

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4538
