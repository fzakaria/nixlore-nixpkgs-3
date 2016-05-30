From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mutable users vs authorizedKeysFiles
Date: Mon, 30 May 2016 20:51:30 +0000
Message-ID: <15841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15841
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a feeling that with `users.mutableUsers = false;`
we should also deny user-uploaded SSH keys:

``` nix
{
# ...
services.openssh.authorizedKeysFiles
  = [ "/etc/ssh/authorized_keys.d/%u" "/root/.ssh/authorized_keys" ]
 ++ lib.optionals users.mutableUsers
    [ ".ssh/authorized_keys" ".ssh/authorized_keys2" ];
#...
}
```

There are security concerns: someone could upload a new SSH key, and we will never know.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15841
