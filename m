From: "est31" <est31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ping6: raw socket: Operation not permitted
Date: Thu, 16 Apr 2020 02:13:45 +0000
Message-ID: <85345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85345
X-GitHub-Login: est31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the `inetutils` package to configuration.nix which includes the `ping6` utility. Trying to run `ping6 google.com` as an unprivileged user gives me the error: "ping6: raw socket: Operation not permitted". It only works once I'm running it through `sudo`. `ping` works just fine as unprivileged user. The issue is with `ping6` only.

I guess it has to be setuid. On ubuntu it works just fine.

**Notify maintainers**

@matthewbauer 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.16, NixOS, 20.03beta1324.21750051b26 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03beta1324.21750051b26"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85345
