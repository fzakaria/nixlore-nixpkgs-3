From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL.so missing in the mesa-drivers package
Date: Thu, 02 Jan 2020 19:44:24 +0000
Message-ID: <40001.c570320341@nixpkgs.nixlore.dev>
In-Reply-To: <40001@nixpkgs.nixlore.dev>
References: <40001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40001#issuecomment-570320341
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't found a better way than to reintroduce libGL.so back to `/run/opengl-driver/lib`:
```
   hardware.opengl = {
     enable = true;
     extraPackages = with pkgs; [
       ...
       libGL
     ];
     setLdLibraryPath = true;
   };
```
