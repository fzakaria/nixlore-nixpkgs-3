From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SUID wrappers (i.e. `sudo`) do not work in FHSEnvs
Date: Sun, 08 Mar 2026 12:02:36 +0000
Message-ID: <69338.c4018925124@nixpkgs.nixlore.dev>
In-Reply-To: <69338@nixpkgs.nixlore.dev>
References: <69338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69338#issuecomment-4018925124
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried using run0 in an fhsenv and it threw:

```Nix
Failed to start transient service unit: Access denied as the requested operation requires interactive authentication. However, interactive authentication has not been enabled by the calling program.
```

This appears to be related to pam and/or login not being done the way it should? https://github.com/systemd/systemd/issues/37149

Further context I have found:

https://github.com/microsoft/WSL/issues/9213 (cc @K900)
https://gitlab.archlinux.org/archlinux/archlinux-wsl/-/issues/13
