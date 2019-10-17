From: "mjsir911" <mjsir911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: znc: Listener ports being set when useLegacyConfig = false
Date: Thu, 17 Oct 2019 06:52:12 +0000
Message-ID: <71279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71279
X-GitHub-Login: mjsir911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to change the listener ports for znc using the `config` option.
```
services.znc = {
  enable = true;
  useLegacyConfig = false;
  mutable = false;

  openFirewall = true;
  config = {
    Listener.Listener0 = {
      Port = 6697;
      SSL = true;
      AllowWeb = false;
    };
  };
}
```
Generated config file looks like this:
```
Version = 1.7.3
<Listener Listener0> 
        AllowWeb = false 
        Port = 6697 
        SSL = true 
</Listener> 
<Listener l> 
        Port = 5000 
        SSL = true 
</Listener>
```
I wouldn't expect `Listener l` to be created, since I manually specified a different listener
```
# nix repl '<nixpkgs/nixos>'
> :p config.services.znc
{ confOptions = { extraZncConf = ""; modules = [ "webadmin" "adminlog" ]; networks = { }; nick = "znc-user"; passBlock = «error: The option `services.znc.confOptions.passBlock' is used but not defined.»; port = 5000; uriPrefix = null; useSSL = true; userModules = [ "chansaver" "controlpanel" ]; userName = "znc"; }; config = { Listener = { Listener0 = { AllowWeb = false; Port = 6697; SSL = true; }; l = { Port = 5000; SSL = true; }; }; Version = "1.7.3"; }; configFile = «derivation /nix/store/m1gzlcxk206y1gr842y0jyvz6b14kc8i-znc-generated.conf.drv»; dataDir = "/var/lib/znc/"; enable = true; extraFlags = [ ]; group = "znc"; modulePackages = [ ]; mutable = false; openFirewall = true; useLegacyConfig = false; user = "znc"; zncConf = «error: The option `services.znc.zncConf' is used but not defined.»; }
```
Relevant piece of the module:
```
config = mkIf cfg.useLegacyConfig {

  services.znc.config = let
    c = cfg.confOptions;
    # defaults here should override defaults set in the non-legacy part
    mkDefault = mkOverride 900;
  in {
    LoadModule = mkDefault c.modules;
    Listener.l = {
      Port = mkDefault c.port;
      IPv4 = mkDefault true;
      IPv6 = mkDefault true;
      SSL = mkDefault c.useSSL;
      URIPrefix = c.uriPrefix;
    };
```
**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.72, NixOS, 19.03.173612.9d55c1430af (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173612.9d55c1430af"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: ['services.znc.useLegacyConfig', 'services.znc.config']
# a list of nixos modules affected by the problem
module: [ 'znc' ]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71279
