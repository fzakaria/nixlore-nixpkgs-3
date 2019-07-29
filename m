From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jenkins plugins should be copied as .jpi
Date: Mon, 29 Jul 2019 22:37:52 +0000
Message-ID: <65580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65580
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Jenkins seems to want its packages in `.jpi` format, which is purely a rename from `.hpi`. See https://issues.jenkins-ci.org/browse/JENKINS-54466. 

I tried adding plugins straight from `jenkinsPlugins2nix`, and while all of them are downloaded *and copied over to JENKINS_HOME*  as `.hpi`, some of them at some point got mysteriously renamed to `.jpi`. It is these packages that fail to initialize, usually with permissions-related issues, and cause my jenkins service to never come up. 

I tried changing `.hpi` to `.jpi` [here](https://github.com/NixOS/nixpkgs/blob/dbb5044408347e3b69dfdea7ffe29f5f62a650fe/nixos/modules/services/continuous-integration/jenkins/default.nix#L196), and lo and behold everything suddenly worked! The plugins and the jenkins service all come up nicely.

Is that safe? Should I create a PR, or would someone else like to make that change?

**To Reproduce**
Steps to reproduce the behavior:
1. Add the following config:
```nix
{
  services.jenkins = {
    enable = true;
    plugins = (import ./jenkinsPlugins.nix {inherit (pkgs) fetchurl stdenv;});
  };
}
```
2. Add [this](https://pastebin.com/AUHUaNuQ) as `jenkinsPlugins.nix`
3. `nixos-rebuild switch`

**Expected behavior**
Jenkins comes up with the given plugins

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.55, NixOS, 19.09.git.bf39fc1 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
  - services.jenkins.plugins
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65580
