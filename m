From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh.listenAddresses cause an infinite recursion
Date: Tue, 14 Apr 2015 22:11:59 +0000
Message-ID: <7354.c93087772@nixpkgs.nixlore.dev>
In-Reply-To: <7354@nixpkgs.nixlore.dev>
References: <7354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7354#issuecomment-93087772
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the minimal configuration with which the module system fails:

```
{
  boot.loader.grub.device = "/dev/sda";
  fileSystems."/".label = "root";
  services.openssh = {
    enable = true;
    listenAddresses = [ { addr = "192.168.77.222"; port = 22; } { addr = "1.1.1.1"; port = 64022; } ];
  };
}
```

Removing any line in this configuration change the error message, or make the configuration work.
