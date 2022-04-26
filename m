From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binary cache failover stalls when DNS lookup fails (while using 'nix-env -i' to install software)
Date: Tue, 26 Apr 2022 07:29:20 +0000
Message-ID: <65768.c1109445981@nixpkgs.nixlore.dev>
In-Reply-To: <65768@nixpkgs.nixlore.dev>
References: <65768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65768#issuecomment-1109445981
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For rebuilds that do not require nix to download anything, you can add `--option substitute false`
e.g.
```
nixos-rebuild switch --option substitute false
```
