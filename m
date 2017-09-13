From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: programs.gnupg.agent.enable = true generates warnings when .gnupg does not exist
Date: Wed, 13 Sep 2017 21:32:42 +0000
Message-ID: <29331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29331
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested the new gnupg agent in NixOS 17.09 and am happy with it but it generates warnings when I log in as root and the `~/.gnupg` directory does not exist.
```
gpg-connect-agent: failed to create temporary file '/root/.gnupg/.#...': No such file or directory
gpg-connect-agent: can't connect to the agent: No such file or directory
```
A workaround is to just create said directory.
I don't know if NixOS should do something about this so feel free to close if this is a "won't fix".

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29331
