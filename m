From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Extra newlines in `/etc/shadow` break auth
Date: Sat, 17 Aug 2019 08:34:52 +0000
Message-ID: <66745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66745
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When I rebuild my system, in `/etc/shadow`, there are extra newlines that break auth:
For example:
```
fpc:$6$/kso5/fq$rqAXrupytU/w1ffomnBIP/575dF3qVoMFG.CblX90XROqUUET1At2Ak6QRtCZvgEU3asxXdY1uFXVY7YMem311
:1::::::
```



**To Reproduce**
I use this config:

``` nix
  users.users.fpc = {
    isNormalUser = true;
    hashedPassword = readFile ./fpc/password.enc;
}
```
```
cat fpc/password.enc 
$6$/kso5/fq$rqAXrupytU/w1ffomnBIP/575dF3qVoMFG.CblX90XROqUUET1At2Ak6QRtCZvgEU3asxXdY1uFXVY7YMem311
```

**Expected behavior** 

The newline shouldn't be there, I think.


**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.66, NixOS, 19.09pre188690.8746c77a383 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre188690.8746c77a383"`
 - channels(syd): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66745
