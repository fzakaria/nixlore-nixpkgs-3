From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch doesn't detect cuda 10-supported card
Date: Thu, 22 Apr 2021 10:42:03 +0000
Message-ID: <75079.c824732207@nixpkgs.nixlore.dev>
In-Reply-To: <75079@nixpkgs.nixlore.dev>
References: <75079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75079#issuecomment-824732207
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge that's fair. In practice we use a `nix-shell` with this in the shell hook:
```
      if [ -e /run/opengl-driver ]; then
        # For nixos:
        export LD_PRELOAD="/run/opengl-driver/lib/libcuda.so"
      elif [ -e /etc/ld.so.cache ]; then # we are likely on NixOS-machine
        # For ubuntu
        echo "Injecting NVIDIA driver path into LD_PRELOAD using cuda_preload.py"
        export LD_PRELOAD=$(${./cuda_preload.py})
      fi
```
We have this little script to find the library on other systems:
``` python
#!/usr/bin/env python3
import subprocess
import re

libraries = subprocess.check_output(
    ["ldconfig", "-f", "/etc/ld.so.conf", "-C", "/etc/ld.so.cache", "-p"],
    universal_newlines=True,
)

# Returns `None` when the lib couldn't be found.
def find_lib(library):
    paths = []

    for match in re.finditer(
        "lib" + library + r"\.so\S* \(libc6,x86-64\) => (.+)", libraries
    ):
        paths.append(match.group(1))

    # Use the shortest path.
    if len(paths) < 1:
        return None
    return min(paths, key=len)


print(
    ":".join(
        path
        for path in [find_lib("cuda"), find_lib("nvidia-fatbinaryloader")]
        if path is not None
    )
)
```
Credit for this approach goes to @nh2
