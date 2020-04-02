From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion on "pkgs" caused by hardware/video/amdgpu-pro.nix and hardware/video/ati.nix
Date: Thu, 02 Apr 2020 06:20:22 +0000
Message-ID: <55199.c607645044@nixpkgs.nixlore.dev>
In-Reply-To: <55199@nixpkgs.nixlore.dev>
References: <55199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55199#issuecomment-607645044
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem to be a problem anymore, I'm not getting infinite recursion with @johanot's or @adamtulinius's gists (though I do with @srhb's, but that's due to https://github.com/NixOS/nixpkgs/issues/19899).

I suspect that at that time, `nix-instantiate` evaluated attribute sets recursively, which it might not do anymore. I've been using `nix-instantiate <file> -A config.system.build.toplevel` to test, setting
```nix
{
    fileSystems."/".device = "test";
    boot.loader.grub.device = "nodev";
}
```
to fix the assertions.

Feel free to say so if this is still a problem (but this needs a better repro then). For now I'll close this
