From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service Jenkins fails to start (timeout, killed by systemd)
Date: Tue, 26 Apr 2016 19:27:23 +0000
Message-ID: <14991.c214859095@nixpkgs.nixlore.dev>
In-Reply-To: <14991@nixpkgs.nixlore.dev>
References: <14991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14991#issuecomment-214859095
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, so that means [this code](https://github.com/NixOS/nixpkgs/blob/release-16.03/nixos/modules/services/continuous-integration/jenkins/default.nix#L163-175) never finishes. Pasted here for reference:

```
  postStart = ''
    until ${pkgs.curl}/bin/curl -s -L ${cfg.listenAddress}:${toString cfg.port}${cfg.prefix} ; do
      sleep 10
    done
    while true ; do
      index=`${pkgs.curl}/bin/curl -s -L ${cfg.listenAddress}:${toString cfg.port}${cfg.prefix}`
      if [[ !("$index" =~ 'Please wait while Jenkins is restarting' ||
              "$index" =~ 'Please wait while Jenkins is getting ready to work') ]]; then
        exit 0
      fi
      sleep 30
    done
  '';
```

I'd try running those curl commands manually, while jenkins starts up, and hope it gives some hints on what's wrong.

FYI, I'm at NixOS 16.03.657.0c12bab and Jenkins works for me. My config:

```
services.jenkins = {
    enable = true;
    port = 5000;
    extraOptions = [ "--httpListenAddress=127.0.0.1" ];
   ...
}
```
