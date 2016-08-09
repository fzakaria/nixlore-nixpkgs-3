From: "jekor" <jekor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-tmpfiles-setup failes on reiserfs (and probably other filesystems)
Date: Tue, 09 Aug 2016 07:48:34 +0000
Message-ID: <17544.c238479128@nixpkgs.nixlore.dev>
In-Reply-To: <17544@nixpkgs.nixlore.dev>
References: <17544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17544#issuecomment-238479128
X-GitHub-Login: jekor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was reading through the original bug in more detail and I saw that they did actually merge a downgrade from error to warning (https://github.com/systemd/systemd/pull/663) at one point for chattr() failure, but not for ACL failure. This is explains why the linked workaround doesn't work. I'll report the issue upstream. In the meantime, here's a workaround for NixOS:
```
  environment.etc = {
    "tmpfiles.d/systemd.conf" = pkgs.lib.mkForce {
      source = pkgs.runCommand "systemd.conf" {} ''
        sed -s 's/^[aA]\+.*$//' < ${pkgs.systemd}/example/tmpfiles.d/systemd.conf > $out
      '';
    };
  };
```
