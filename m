From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo vm: Add cairo as runtime dependency
Date: Sun, 03 Apr 2016 05:58:49 +0000
Message-ID: <14414.c204880336@nixpkgs.nixlore.dev>
In-Reply-To: <14414@nixpkgs.nixlore.dev>
References: <14414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14414#issuecomment-204880336
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukego How is `propagatedBuildInput` helping you? Which additional change do you do in your image to make this work? What I do is that I execute this bash function:

``` bash
function libcairo32 () {
    find /nix/store/*cairo* -name 'libcairo.so*' | xargs file | grep 'ELF 32' | head -n 1 | cut --delimiter=':' --fields=1 | xclip -in -filter -selection clipboard
    echo "Path to libcairo.so 32bits copied to clipboard"
}
```

It copies in the clipboard the path to the `.so` file. This means you have to manually fix all your new images and you have to fix all your old images each time you garbage collect the nix paths. This is far from satisfactory. A better solution would be:
- all VMs come with a specific text file that would map library names to paths. Something like:
  
  ``` json
  {
      "cairo": "/nix/store/..",
      "libgit2": "/nix/store/..."
  }
  ```
- then, the image would look into this file before trying hard-coded paths
