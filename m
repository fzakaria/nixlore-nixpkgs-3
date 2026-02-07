From: "SaltedFishesNG" <SaltedFishesNG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Sat, 07 Feb 2026 10:28:57 +0000
Message-ID: <487497.c3864110936@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#issuecomment-3864110936
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260207102857.uvg5qwEBI3jS5tv3X5H2DofuHN5cWzh1zA4fYS1myIk@z>

> I feel like the question needs to be asked: i can't think of a single scenario in NixOS where you have a luks encrypted disk that is encrypted with a systemd plugin but you don't have systemd-cryptsetup available.
> 
> Can't people just type `systemd-cryptsetup attach` instead?
> 
> Is this just about UX?

I don’t think this is just about UX, and systemd-cryptsetup attach isn’t a drop-in replacement.

If you have multiple LUKS keys — say a passphrase plus a TPM2/FIDO2/PKCS11 token — and you accidentally remove the passphrase keyslot, then the token is the only remaining way to authenticate. In that case the only recovery option is:
```
sudo cryptsetup luksAddKey --token-only /dev/sda2

```
systemd-cryptsetup doesn’t have a --token-only mode and will always prompt for a passphrase, so it simply can’t handle this scenario.

I encountered this problem and I don't want others to experience it.
