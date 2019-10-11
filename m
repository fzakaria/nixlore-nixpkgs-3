From: "GlennS" <GlennS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Journalbeat service fails to start
Date: Fri, 11 Oct 2019 04:01:48 +0000
Message-ID: <70949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70949
X-GitHub-Login: GlennS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

If you enable `service.journalbeat` on NixOS 19.09, it will not find your journald logs.

As a result, it will immediately terminate. It will then restart 5 times, doing exactly the same thing, then stop with an error.

This has broken since NixOS 19.03. Perhaps the journald logs have moved?

The version of Journalbeat is 6.8.3. From the [documentation](https://www.elastic.co/guide/en/beats/journalbeat/6.8/configuration-journalbeat-options.html#journalbeat-options):

> By default, Journalbeat reads log events from the default systemd journals.

I've able to make it start by adding the following lines to services.journalbeat.extraConfig, but I don't know if this is actually correct (there are a lot of journal files in this folder):

```
journalbeat.inputs:
  - paths:
    - "/var/log/journal/"
```

**To Reproduce**
Edit your configuration.nix to include:

```
  services.journalbeat = {
    enable = true;
    extraConfig = ''
      # Journalbeat needs at least one output to be defined.
      output.console:
        pretty: true
    '';
  };
```

`sudo nixos-rebuild test`
`systemctl status journalbeat`

The service will fail to start, with some red text.

**Expected behavior**

The service should be `active (running)`.

**Screenshots**
N/A

**Additional context**

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.78, NixOS, 19.09.716.88bbb3c8096 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(glenn): `"nixpkgs-19.09.716.88bbb3c8096"`
 - channels(root): `"nixos-19.09.716.88bbb3c8096"`
 - nixpkgs: `/home/glenn/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: 
 - services.journalbeat
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70949
