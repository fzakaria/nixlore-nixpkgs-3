From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Configuration does not fail to build when sudoers has an error
Date: Fri, 06 Jun 2014 16:47:26 +0000
Message-ID: <2850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2850
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is an edge case. Here is what I have in [`configuration.nix`](http://notepad.cc/hechiko23):

```
security.sudo.configFile = "Defaults env_keep+=HOME";
```

This creates a sudoers file without a newline at the end of the file. Sudo considers this a syntax error and stops working.

According to [`sudo.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/sudo.nix#L41):

> Note: if syntax errors are detected in this file, the NixOS configuration will fail to build.

So I think this is a bug.

I'm using nixos-14.04.291.a4ac76b-i686-linux.ova.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2850
