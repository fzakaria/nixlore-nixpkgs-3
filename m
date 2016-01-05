From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild does not apply UID/GID change when mutableUsers = false
Date: Tue, 05 Jan 2016 23:57:50 +0000
Message-ID: <12170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12170
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to #11317, I changed the UID of nm-openvpn manually and later disabled `mutableUsers`. Now that the bug has been fixed, I'm getting this when I run nixos-rebuild:

```
warning: not applying GID change of group ‘nm-openvpn’
warning: not applying UID change of user ‘nm-openvpn’
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12170
