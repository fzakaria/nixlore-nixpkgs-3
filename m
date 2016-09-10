From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS sshd_config and/or PAM(?) breaks this config
Date: Sat, 10 Sep 2016 22:56:55 +0000
Message-ID: <18503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18503
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

SSH supports denying password authentication _except_ for clients on the local network with a sshd_config snippet like this[1]:

```
PasswordAuthentication no

Match address 192.0.2.0/24
    PasswordAuthentication yes
```

This works on e.g. Ubuntu (and I presume all major distros). However, it doesn't work on NixOS.
### Steps to reproduce

Server configuration.nix snippet:

```
  services.openssh = {
    enable = true;
    passwordAuthentication = false;
    extraConfig = ''
      # LogLevel DEBUG3

      # Allow password authentication on local network
      Match Address 192.168.1.0/24
          PasswordAuthentication yes
    '';
  };
```

Connecting with a client, forcing password authentication:

```
ssh -o PreferredAuthentications=password -o PubkeyAuthentication=no $server
```

Give it your password, but you'll still be denied access.
## Technical details
- System: NixOS 16.03 / 16.09

[1] http://askubuntu.com/questions/101670/how-can-i-allow-ssh-password-authentication-from-only-certain-ip-addresses

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18503
