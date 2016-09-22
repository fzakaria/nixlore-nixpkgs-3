From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install doesn't ask for root password anymore
Date: Thu, 22 Sep 2016 05:29:45 +0000
Message-ID: <18808.c248816175@nixpkgs.nixlore.dev>
In-Reply-To: <18808@nixpkgs.nixlore.dev>
References: <18808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18808#issuecomment-248816175
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any reason you can't do something like this?

```
if [ -z "$noRootPasswd" ] && [ -x "$mountPoint/$(readlink -f $mountPoint/var/setuid-wrappers/passwd)" ] && [ -t 0 ]; then
    echo "setting root password..."
    chroot $mountPoint /var/setuid-wrappers/passwd
fi
```
