From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutableUsers break if you have password file on a non-root partition
Date: Sat, 15 Nov 2014 17:21:33 +0000
Message-ID: <4990.c63180074@nixpkgs.nixlore.dev>
In-Reply-To: <4990@nixpkgs.nixlore.dev>
References: <4990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4990#issuecomment-63180074
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
...
  fileSystems."/home" =
    { device = "/dev/disk/by-uuid/8ffb2eba-8f85-4d96-8c0c-1311a635faf5";
      fsType = "btrfs";
      options = "subvol=data";
    };
...
    users = {
      mutableUsers = false;

      extraUsers = {
        abbradar = rec {
          home = "/home/abbradar";
          #passwordFile = "${home}/.password";
          passwordFile = "/root/.abbradar.passwd";
        };
      };
    };
...
```
