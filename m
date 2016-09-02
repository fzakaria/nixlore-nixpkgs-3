From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port 2015-11-10 -> 2016-04-18
Date: Fri, 02 Sep 2016 20:07:28 +0000
Message-ID: <18228.c244475367@nixpkgs.nixlore.dev>
In-Reply-To: <18228@nixpkgs.nixlore.dev>
References: <18228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18228#issuecomment-244475367
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @ehmry another one :D
I've also pushed a standalone port of rc a little while ago if you like running rc scripts on a server but don't want the whole p9p.

Btw, my plumber service unit is:

```
{ config, pkgs, ... }:
let

  plumbScript = pkgs.writeScriptBin "plumb" ''
    #!${pkgs.plan9port}/plan9/bin/rc
      exec ${pkgs.plan9port}/plan9/bin/plumb $*
  '';

in {
  systemd.user.services.p9p-plumber = rec {
    description = "Plan9port plumber daemon";
    script = ''
      PATH=$PATH:/run/current-system/sw/bin:${pkgs.plan9port}/plan9/bin
      DISPLAY=:${toString(let display = config.services.xserver.display;in if display != null then display else 0)}
      NAMESPACE=$(${pkgs.plan9port}/plan9/bin/namespace)
      ${pkgs.coreutils}/bin/mkdir -p $NAMESPACE >/dev/null 2>&1 || true
      ${pkgs.plan9port}/plan9/bin/plumber
    '';
    serviceConfig = {
      Type = "forking";
      Restart = "always";
      RestartSec = "1000ms";
    };
    wantedBy = [ "default.target" ];
    after = [ "graphical.target" ];
  };
  environment.systemPackages = [ plumbScript ];
}
```

I'm also using the following:

```
{ config, pkgs, ... }:
let

  acmeScript = pkgs.writeScriptBin "acme" ''
    #!${pkgs.plan9port}/plan9/bin/rc
    PATH='${pkgs.plan9port}/plan9/bin' ^ ':' ^ $PATH
    SHELL=${pkgs.plan9port}/plan9/bin/rc
    fixfont='${pkgs.plan9port}/plan9/font/fixed/unicode.10x20.font'
    varfont='${pkgs.plan9port}/plan9/font/luc/unicode.10.font'
    exec ${pkgs.plan9port}/plan9/bin/acme -a -f $varfont -F $fixfont $*
  '';

  ninepScript = pkgs.writeScriptBin "9p" ''
    #!${pkgs.plan9port}/plan9/bin/rc
    PATH='${pkgs.plan9port}/plan9/bin' ^ ':' ^ $PATH
    exec ${pkgs.plan9port}/plan9/bin/9p $*
  '';

  samScript = pkgs.writeScriptBin "sam" ''
    #!${pkgs.plan9port}/plan9/bin/rc
    PATH='${pkgs.plan9port}/plan9/bin' ^ ':' ^ $PATH
    SHELL=${pkgs.plan9port}/plan9/bin/rc
    font='${pkgs.plan9port}/plan9/font/luc/unicode.10.font'
    font=$font exec ${pkgs.plan9port}/plan9/bin/sam $*
  '';

in {
  environment.systemPackages = [ acmeScript ninepScript samScript ];
}
```

I have units for fontsrv and it's mounting as well:

```
{ config, pkgs, ... }:
{
  systemd.user.services.p9p-fontsrv = rec {
    description = "Plan9port fontsrv user daemon";
    path = [ "${pkgs.plan9port}/plan9" ];
    script = ''
      DISPLAY=:${toString(let display = config.services.xserver.display;in if display != null then display else 0)}
      NAMESPACE=$(${pkgs.plan9port}/plan9/bin/namespace)
      ${pkgs.coreutils}/bin/mkdir -p $NAMESPACE >/dev/null 2>&1 || true
      ${pkgs.plan9port}/plan9/bin/fontsrv
    '';
    serviceConfig = {
      #PrivateTmp = true;
      Restart = "always";
      RestartSec = "1000ms";
    };
    wantedBy = [ "default.target" ];
    after = [ "graphical.target" ];
    before = [ "p9p-fontsrv-mount.service" ];
  };
}
```

```
{ config, pkgs, ... }:
{
  systemd.user.services.p9p-fontsrv-mount = rec {
    description = "Plan9port fontsrv mount daemon";
    preStart = ''
      ${pkgs.coreutils}/bin/mkdir -p $HOME/mnt/font >/dev/null 2>&1 || true
      ${pkgs.coreutils}/bin/ln -s -T ${pkgs.plan9port}/plan9/font $HOME/mnt/9fnt >/dev/null 2>&1 || true
      ${config.security.wrapperDir}/fusermount -u $HOME/mnt/font >/dev/null 2>&1 || true
      ${pkgs.utillinux}/bin/umount $HOME/mnt/font >/dev/null 2>&1 || true
    '';
    script = ''
      PATH=${config.security.wrapperDir}:$PATH
      DISPLAY=:${toString(let display = config.services.xserver.display;in if display != null then display else 0)}
      NAMESPACE=$(${pkgs.plan9port}/plan9/bin/namespace)
      ${pkgs.plan9port}/plan9/bin/9pfuse -D $NAMESPACE/font $HOME/mnt/font
    '';
    postStop = ''
      ${config.security.wrapperDir}/fusermount -u $HOME/mnt/font >/dev/null 2>&1 || true
      ${pkgs.utillinux}/bin/umount $HOME/mnt/font >/dev/null 2>&1 || true
    '';
    serviceConfig = {
      Type = "forking";
      #JoinsNamespaceOf = [ "p9p-fontsrv.service" ];
      Restart = "always";
      RestartSec = "2000ms";
    };
    wantedBy = [ "default.target" ];
    after = [ "graphical.target" "p9p-fontsrv.service" ];
    requires = [ "p9p-fontsrv.service" ];
  };
}
```

But I don't use fontsrv since I'm happy with the unicode font I've hardcoded into my acme script.

Anyhow, I've been using plan9 or p9p on and off since 07' at least so most of my stuff goes back to 9fans... Still, nice to see there's some users around still :)
