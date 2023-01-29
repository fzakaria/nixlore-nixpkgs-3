From: "euonymos" <euonymos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List-generations and rollback to any configuration
Date: Sun, 29 Jan 2023 04:49:53 +0000
Message-ID: <24374.c1407561178@nixpkgs.nixlore.dev>
In-Reply-To: <24374@nixpkgs.nixlore.dev>
References: <24374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24374#issuecomment-1407561178
X-GitHub-Login: euonymos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Use this to boot to a previous generation. Replace 28 with your generation.
> 
> ```
> nix-env --switch-generation 28 -p /nix/var/nix/profiles/system
> ```

Didn't work for me for some reason. It said it did switch, but I still saw a newer version from the last profile. `nixos-rebuild switch --rollback` did the job.
