From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: Print the outPath of derivation for option values.
Date: Sat, 20 Dec 2014 10:51:22 +0000
Message-ID: <5405.c67732007@nixpkgs.nixlore.dev>
In-Reply-To: <5405@nixpkgs.nixlore.dev>
References: <5405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5405#issuecomment-67732007
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric, I guess we might want to merge this before the release.

The previous patches are now able to do the following:

```
$ nixos-option system.nssModules
Value:
{ list = [ "/nix/store/kbl6k9wygy98w7rqgahmsr73nslaxqc4-systemd-212" ]; path = "/nix/store/kbl6k9wygy98w7rqgahmsr73nslaxqc4-systemd-212/lib"; }

[…]
```

and the old error message

```
$ nixos-option system.nssModule
error: attribute `config.system.nssModule' missing, at (string):1:1
(use `--show-trace' to show detailed location information)
```

is now replaced by a friendlier one:

```
$ nixos-option system.nssModule
An error occurred while looking for attribute names.
error: attribute `system.nssModule' missing
```
