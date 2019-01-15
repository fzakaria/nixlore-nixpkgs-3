From: "mightybyte" <mightybyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS services.gitlab-runner builds fail
Date: Tue, 15 Jan 2019 13:55:46 +0000
Message-ID: <53985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53985
X-GitHub-Login: mightybyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I enable gitlab-runner and trigger a build from gitlab I get the following error:

```
Failed to start process: exec: "su": executable file not found in $PATH
```

I was able to fix this by adding the following to my `configuration.nix`:

```
systemd.services.gitlab-runner.path = [ "/run/wrappers" ];
```

But a different approach should probably be used to fix `services.gitlab-runner` out of the box.

### Steps to reproduce

Add the following to `configuration.nix`:

```
  services.gitlab-runner = {
    enable = true;
    configFile = /path/to/config.toml;
  };
```

You can also use an appropriate `configOptions` field instead of `configFile`.  Get it connected to a gitlab project and trigger a build.  The build immediately fails with the above error message.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.910.c15e342304a (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53985
