From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd confinement tries to create /usr directory and logs an error
Date: Sat, 06 Jul 2019 18:21:49 +0000
Message-ID: <64392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64392
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When we enable `confinement`,  systemd insists on creating `/usr` which it fails at because `/` is mounted read-only between it trying to create `/usr` and  `TemporaryFileSystem=/` being executed.

I have no idea _why_ it is trying to create `/usr` in the first place


cc @aszlig 

### Steps to reproduce

```
    systemd.services.flopsewops = {
      wantedBy = [ "multi-user.target" ];
      confinement.enable = true;
      confinement.mode = "chroot-only";
      script = "while true; do echo hey; sleep 1; done";
      serviceConfig = {
        StateDirectory = "flopsewopos";
      };
    };

```

```
Jul 06 19:59:07 t430s systemd[1]: Started flopsewops.service.
Jul 06 19:59:07 t430s systemd[8793]: Failed to create directory at /nix/store/4pddxxlhqpphm1dq63imiqgwaqnb71rd-flopsewops-chroot/usr: Read-only file system
Jul 06 19:59:07 t430s fw8x1n0iwd2nzbmrsii4apyxxsmryli8-unit-script-flopsewops-start[8793]: hey
```


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64392
