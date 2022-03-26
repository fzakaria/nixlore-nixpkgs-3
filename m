From: "sminf" <sminf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: tmpOnTmpfs size option
Date: Sat, 26 Mar 2022 13:16:44 +0000
Message-ID: <23912.c1079692626@nixpkgs.nixlore.dev>
In-Reply-To: <23912@nixpkgs.nixlore.dev>
References: <23912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23912#issuecomment-1079692626
X-GitHub-Login: sminf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pinpox have you tried increasing size of /tmp ? eg
> 
> ```
> services.logind.extraConfig = ''
>     RuntimeDirectorySize=20G
>   '';
> ```
configuration.nix
```nix
{
  services.logind.extraConfig = ''
    RuntimeDirectorySize=8G
    RuntimeDirectoryInodesMax=1048576  
  '';
}
```
Rebuild nixos and reboot.
