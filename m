From: "gcerar" <gcerar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding mount options for swap
Date: Sun, 01 Mar 2015 12:59:13 +0000
Message-ID: <6603.c76595697@nixpkgs.nixlore.dev>
In-Reply-To: <6603@nixpkgs.nixlore.dev>
References: <6603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6603#issuecomment-76595697
X-GitHub-Login: gcerar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still can't figure out solution with documentation @joelmo pointed out. If I put
```
swapDevices =
[
    label = "swap";
    options = "defaults,discard";  # <--- raises error
]
```
raises an error. I am using NixOS 14.12 stable.
```
fileSystems =
{
    # ...
    "???" = {  # What to put here?
        label = "nix-swap";
        fsType = "swap";
        options = "defaults,discard";
    };
};
```
As far as I know swap partition does not have mounting point.
