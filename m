From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adding a host to the `serverAliases` does not cause a refetch of the let's encrypt certificate.
Date: Fri, 17 Apr 2020 10:20:16 +0000
Message-ID: <85437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85437
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is. 


I use code like this:
```
        services.nginx.virtualHosts =
          {
            "${head (cfg.hosts)}" =
              {
                enableACME = true;
                forceSSL = true;
                locations."/".proxyPass =
                  "http://localhost:${builtins.toString (cfg.port)}";
                serverAliases = tail cfg.hosts;
              };
          };
```

Whenever I add a host to `cfg.hosts` at the end, the let'sencrypt certificate is not refetched, and as a result the certificate is not valid for that alias.
When I add the new alias to the front of `cfg.hosts`, it does work. (Then it's not a `serverAlias`.)

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.92, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
- nginx
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85437
