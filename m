From: "codymikol" <codymikol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL.so missing in the mesa-drivers package
Date: Tue, 08 Oct 2024 10:05:00 +0000
Message-ID: <40001.c2399419746@nixpkgs.nixlore.dev>
In-Reply-To: <40001@nixpkgs.nixlore.dev>
References: <40001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40001#issuecomment-2399419746
X-GitHub-Login: codymikol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't found a better way than to reintroduce libGL.so back to `/run/opengl-driver/lib`:
> 
> ```
>    hardware.opengl = {
>      enable = true;
>      extraPackages = with pkgs; [
>        ...
>        libGL
>      ];
>      setLdLibraryPath = true;
>    };
> ```

Thank you for this, I've spent 3 days trying to make libGL.so availalbe and this finally did it :pray:
