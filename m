From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix hash of eclipse_sdk_442_hash 32bit
Date: Tue, 21 Apr 2015 19:59:54 +0000
Message-ID: <7500.c94920142@nixpkgs.nixlore.dev>
In-Reply-To: <7500@nixpkgs.nixlore.dev>
References: <7500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7500#issuecomment-94920142
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hash lengths: both base16 and base32 notations are supported for hashes (and the lengths are checked).

```
$ nix-hash --type sha256 --to-base32 9f4238ce9f887a1a57bbc6c6898e43357d14a6d74f59385327813c5e82aa735d
0pbkma15wg414x9khnagsyk18z9m8f78kin6pdbilyl8kz73hhlz
```

Your change isn't just a change of format, but a real change of the hash (otherwise you wouldn't get an error).
