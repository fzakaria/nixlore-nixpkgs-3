From: "csbrandt" <csbrandt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab-runner.service not recocnized by gitlab
Date: Thu, 18 Oct 2018 15:01:25 +0000
Message-ID: <48668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48668
X-GitHub-Login: csbrandt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After configuring and running `nixos-rebuild switch` the service is started, i.e.
`starting the following units: gitlab-runner.service`

The runner is not recognized by gitlab under `admin/runners` shows `Runners currently online: 0`

### Steps to reproduce
```
  services.gitlab-runner = {
    enable = true;
    configOptions = {
      concurrent = 7;
      runners = [
        {
          name = "nix";
          url = "<URL>";
          token = "<TOKEN>";
          executor = "docker";
          builds_dir = "";
          docker = {
            host = "";
            image = "nixos/nix";
            privileged = true;
            disable_cache = true;
            cache_dir = "";
          };
      }];
    };
  };
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/kic17fw8wil74k04kzh3dha43izrr9j3-bash-interactive-4.4-p23-dev
copying path '/nix/store/kic17fw8wil74k04kzh3dha43izrr9j3-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.892.c06f5302f63 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48668
