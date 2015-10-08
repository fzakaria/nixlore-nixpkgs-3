From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration dies on line 326
Date: Thu, 08 Oct 2015 08:05:09 +0000
Message-ID: <10261.c146450439@nixpkgs.nixlore.dev>
In-Reply-To: <10261@nixpkgs.nixlore.dev>
References: <10261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10261#issuecomment-146450439
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a few more nixos-rebuild's and found that if I tested `realpath /proc/1/exe` right before calling `nixos-rebuild switch` would give me a valid path, but it would still crash on `abs_path("/proc/1/exe")`, after which `realpath /proc/1/exe` would give me that it could not be found. So the cause has to be in the script itself somewhere.
