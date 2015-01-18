From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx service doesn't start on reboot
Date: Sun, 18 Jan 2015 22:17:24 +0000
Message-ID: <5832.c70429034@nixpkgs.nixlore.dev>
In-Reply-To: <5832@nixpkgs.nixlore.dev>
References: <5832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5832#issuecomment-70429034
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try something like:
```
systemd.services.nginx = {
  after = [ "sys-subsystem-net-devices-<interface>.device" ];
  wants = [ "sys-subsystem-net-devices-<interface>.device" ];
}
```
And see if it solves the problem at startup.
