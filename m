From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh.listenAddresses cause an infinite recursion
Date: Mon, 13 Apr 2015 07:00:12 +0000
Message-ID: <7354.c92238401@nixpkgs.nixlore.dev>
In-Reply-To: <7354@nixpkgs.nixlore.dev>
References: <7354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7354#issuecomment-92238401
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how I have sshd set up in configuration.nix:

```
# Enable the OpenSSH daemon.
    openssh = {
      enable = true;
      listenAddresses = [ { addr = "192.168.77.222"; port = 22; } { addr = "1.1.1.1"; port = 64022; } ];
    };
```
