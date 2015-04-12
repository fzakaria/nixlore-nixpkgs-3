From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Samba: reduce bloat by linking dynamically
Date: Sun, 12 Apr 2015 12:19:02 +0000
Message-ID: <110.c92047985@nixpkgs.nixlore.dev>
In-Reply-To: <110@nixpkgs.nixlore.dev>
References: <110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110#issuecomment-92047985
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$  du -sch $(nix-store -qR $(nix-build -A samba_light))
...
162M    /nix/store/kml4z8cdrqjdbibzzil1wzzj5vl34r2l-samba-4.2.0
447M    total

$ du -sch $(nix-store -qR $(nix-build -A samba))
...
159M    /nix/store/wykzvg6bn0mip4dir7qzpfkm56a4ikgp-samba-4.2.0
841M    total
```
