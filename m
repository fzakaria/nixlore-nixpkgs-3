From: "jeremyschlatter" <jeremyschlatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: Shared folders not working
Date: Thu, 29 May 2025 00:03:28 +0000
Message-ID: <46529.c2917874957@nixpkgs.nixlore.dev>
In-Reply-To: <46529@nixpkgs.nixlore.dev>
References: <46529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46529#issuecomment-2917874957
X-GitHub-Login: jeremyschlatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, works like this in the config:
> 
> ```
> "/mnt" = {
>   device = ".host:/";
>   fsType = "fuse./run/current-system/sw/bin/vmhgfs-fuse";
>   options = ["umask=22" "uid=1000" "gid=1000" "allow_other" "defaults" "auto_unmount"];
> };
> ```
> 
> Thanks!

For anyone else who makes the same mistake I did, the above config does not go in the top level of your NixOS config. It goes under `fileSystems`, eg:

```
fileSystems."/mnt" = {
  device = ".host:/";
  fsType = "fuse./run/current-system/sw/bin/vmhgfs-fuse";
  options = ["umask=22" "uid=1000" "gid=1000" "allow_other" "defaults" "auto_unmount"];
};
```
