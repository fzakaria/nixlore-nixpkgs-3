From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Home-assistant package integration test failure
Date: Thu, 12 Mar 2020 21:25:48 +0000
Message-ID: <82441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82441
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Related to ZHF: #80379 

It seems this test is broken because attribute sets in nix are sorted by default.

I've done some tests and found out that not specifying `--preserve-key-order` changes the order of the keys in the json and thus also breaks the conversion back to yaml, because homeassistant expects the yaml to be sorted.

```
$ nix-shell -p remarshal
$ cat tmp.yaml 
homeassistant:
  auth_providers:
    - type: legacy_api_password
      api_password: http_password

$ yaml2json tmp.yaml | json2yaml
homeassistant:
  auth_providers:
  - api_password: http_password
    type: legacy_api_password

$ yaml2json --preserve-key-order tmp.yaml | json2yaml --preserve-key-order
homeassistant:
  auth_providers:
  - type: legacy_api_password
    api_password: http_password
```

If the `- type: ...` is not the first key, this behavior breaks.
Because the builtins.toJSON builtin is used to create the first JSON and I already tested with setting `--preserve-key-order`, I think the nix attribute sets are ordered and that's causing this issue.

**To Reproduce**
Steps to reproduce the behavior:
1. Build a VM with the following file:
```
# vm.nix
{ pkgs, lib, config, ... }:
{
  services.home-assistant = {
    enable = true;
    config = {
      homeassistant = {
        name = "Home";
        time_zone = "UTC";
        latitude = "0.0";
        longitude = "0.0";
        elevation = 0;
        auth_providers = [
          {
            type = "legacy_api_password";
            api_password = "test1234";
          }
        ];
      };
    };
  };

  users.users.root.initialPassword = "root";
}
```
2. Run `cat /var/lib/hass/configuration.yaml`
3. See the `type` and `api_password` in the incorrect order.

**Expected behavior**

The original order as specified in the nix file is preserved, instead of ordering alphabetically (?).

**Other information**

Maybe #75584 will solve this or help fix this by allowing flags or something.
Possibly related to #81986.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.7-hardened, NixOS, 20.09pre215947.82b54d49066 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(rick): `""`
 - channels(root): `"nixos-20.09pre215947.82b54d49066, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

Ping @dotlambda

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82441
