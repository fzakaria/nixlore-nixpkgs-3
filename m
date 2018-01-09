From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu-pro no longer works on unstable
Date: Tue, 09 Jan 2018 03:53:56 +0000
Message-ID: <33619.c356172765@nixpkgs.nixlore.dev>
In-Reply-To: <33619@nixpkgs.nixlore.dev>
References: <33619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33619#issuecomment-356172765
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then you're comparing mesa and the amdgpu-pro opengl/vulkan drivers, but yeah, they are pretty close these days, e.g. https://www.phoronix.com/scan.php?page=article&item=amdvlk-radv-amdgpupro&num=1

One caveat is that you'll have to enable floating point textures in mesa to get full opengl 4.5 support.  You can do that like:

```
nixpkgs.config.packageOverrides = pkgs: {
    mesa_drivers = (mesa_noglu.override { enableTextureFloats = true; }).drivers;
}
```

Which will unfortunately require compiling mesa.  This is due to patent issues.
