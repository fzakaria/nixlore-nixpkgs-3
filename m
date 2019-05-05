From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: state-1-init failure with boot.panic_on_fail can lose error messages
Date: Sun, 05 May 2019 20:37:26 +0000
Message-ID: <61007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61007
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've discovered this issue while running the NixOS tests for VirtualBox. There the tests set the `boot.panic_on_fail` kernel parameter resulting in `panicOnFail` being set to 1 in `stage-1-init.sh`. In my case the mount command for mounting the root filesystem failed, but I have only seen traces of a few earlier commands being executed, the kernel panic, but no error message from mount. I added a sleep between the mount and the following line that calls fail:

```
    # For CIFS mounts, retry a few times before giving up.
    local n=0
    while true; do
        mount "/mnt-root$mountPoint" && break
        sleep 3 # sleep added
        if [ "$fsType" != cifs -o "$n" -ge 10 ]; then fail; break; fi
        echo "retrying..."
        n=$((n + 1))
    done
```

then I could see the errors from mount, the errors from mount somehow had time to go through. This error might be related to the fact that the console of this VM is a serial port.

### Steps to reproduce

Do something that will result in mount failure in [virtualbox tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/virtualbox.nix), such as changing the share name of the share to be mounted:

```
    fileSystems."/" = {
      device = "vboxshare"; # change it so it will be wrong
      fsType = "vboxsf";
    };
```

then run the tests:
```
nix-build -A nixosTests.virtualbox
```

You should get a kernel panic without seeing what the cause is (share does not exist).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61007
