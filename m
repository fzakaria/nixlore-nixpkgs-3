From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: create data directory with correct permissions
Date: Mon, 05 Aug 2019 15:21:14 +0000
Message-ID: <66073.rc310659069@nixpkgs.nixlore.dev>
In-Reply-To: <66073.rc310651995@nixpkgs.nixlore.dev>
References: <66073@nixpkgs.nixlore.dev> <66073.rc310651995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66073#discussion_r310659069
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -148,7 +148,7 @@ in
>  
>      systemd.tmpfiles.rules = [
>        "e '${stateDir}' 0700 unifi - - -"

Yes as expected:
```
systemd-tmpfiles[499]: fchmod() of /var/lib/unifi/lib failed: Read-only file system
```
