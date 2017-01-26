From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.cleanTmpDir=true` removes files in /tmp too late
Date: Thu, 26 Jan 2017 17:00:56 +0000
Message-ID: <4825.c275444887@nixpkgs.nixlore.dev>
In-Reply-To: <4825@nixpkgs.nixlore.dev>
References: <4825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4825#issuecomment-275444887
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I would prefer this option not to be removed, since I am using it and I have no plans to use `nixops send-keys`.
To prevent this bug, I am adding the following config options to `configuration.nix`:
```Nix
{
    systemd.services = {
      systemd-tmpfiles-setup.before = [ "sysinit.target" ];
      systemd-update-utmp.after = [ "systemd-tmpfiles-setup.service" ];
    };
}
```
