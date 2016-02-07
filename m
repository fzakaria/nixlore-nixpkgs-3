From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssh: Toggling PasswordAuthentication via Match config doesn't work.
Date: Sun, 07 Feb 2016 18:38:08 +0000
Message-ID: <12867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12867
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Imagine a configuration like this:

```
  services.openssh.enable = true;
  services.openssh.passwordAuthentication = false;
  services.openssh.challengeResponseAuthentication = false;
  services.openssh.gatewayPorts = "yes";
  services.openssh.extraConfig = ''
    Match User aquagon
    PasswordAuthentication yes
  '';
```

The intention is that password authentication should be disabled for all accounts except this specific one. If you do this, then sshd will allow you to supply a password, but you won't be able to log in.

Conversely, if I set passwordAuthentication = true but disable it for everyone _but_ aquagon using an inverse match, it is nevertheless possible to login using a password, and it shouldn't be.

I suspect this has something to do with the sshd PAM configuration.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12867
