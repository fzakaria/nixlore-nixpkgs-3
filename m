From: "backuitist" <backuitist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS UEFI installation instructions incomplete
Date: Fri, 10 Nov 2017 14:40:52 +0000
Message-ID: <9096.c343490466@nixpkgs.nixlore.dev>
In-Reply-To: <9096@nixpkgs.nixlore.dev>
References: <9096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9096#issuecomment-343490466
X-GitHub-Login: backuitist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be nice to have instructions for amending an existing EFI partition. I want to install NixOS along with Ubuntu which previously configured the EFI partition to run grub on its partition (at least that's how I understand it).

In the existing EFI partition, I can see `EFI/ubuntu/grub.cfg` with the following:
```
search.fs_uuid 32bc63c8-a61d-4a8c-bbe8-e9978541ae84 root 
set prefix=($root)'/boot/grub'
configfile $prefix/grub.cfg
```

Should I amend this file?
