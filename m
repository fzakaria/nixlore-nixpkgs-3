From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service Jenkins fails to start (timeout, killed by systemd)
Date: Sun, 01 May 2016 21:21:23 +0000
Message-ID: <14991.c216073503@nixpkgs.nixlore.dev>
In-Reply-To: <14991@nixpkgs.nixlore.dev>
References: <14991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14991#issuecomment-216073503
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks as broken as ever from here:
```
# 16.03.678.2597f52 (Emu) 

services.jenkins = {
    enable = true;
    port = 5000;
    extraOptions = [ "--httpListenAddress=127.0.0.1" ];
};
```
returns
```
● jenkins.service - Jenkins Continuous Integration Server
   Loaded: loaded (/nix/store/g65iqacwkpllifmpvj1l8anaf8jaq3lx-unit-jenkins.service/jenkins.service; bad; vendor preset: enabled)
   Active: failed (Result: timeout) since Sun 2016-05-01 23:06:16 CEST; 47ms ago
  Process: 18065 ExecStartPost=/nix/store/hkc5xhmp2i7lsvsdyrsvklmfymgzfmsf-unit-script/bin/jenkins-post-start (code=killed, signal=TERM)
  Process: 18064 ExecStart=/nix/store/jnsm46g9wy27n93wfpxrwahafh7221ky-unit-script/bin/jenkins-start (code=exited, status=0/SUCCESS)
  Process: 18059 ExecStartPre=/nix/store/zm7ys3hhbzgycfz58f0zh8a9dx5dz8w7-unit-script/bin/jenkins-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 18064 (code=exited, status=0/SUCCESS)

May 01 23:04:55 nixos jenkins-start[18064]:         at jenkins.InitReactorRunner.run(InitReactorRunner.java:44)
May 01 23:04:55 nixos jenkins-start[18064]:         at jenkins.model.Jenkins.executeReactor(Jenkins.java:935)
May 01 23:04:55 nixos jenkins-start[18064]:         at jenkins.model.Jenkins.<init>(Jenkins.java:816)
May 01 23:04:55 nixos jenkins-start[18064]:         at hudson.model.Hudson.<init>(Hudson.java:83)
May 01 23:04:55 nixos jenkins-start[18064]:         at hudson.model.Hudson.<init>(Hudson.java:79)
May 01 23:04:55 nixos jenkins-start[18064]:         at hudson.WebAppMain$3.run(WebAppMain.java:225)
May 01 23:06:16 nixos systemd[1]: jenkins.service: Start-post operation timed out. Stopping.
May 01 23:06:16 nixos systemd[1]: Failed to start Jenkins Continuous Integration Server.
May 01 23:06:16 nixos systemd[1]: jenkins.service: Unit entered failed state.
May 01 23:06:16 nixos systemd[1]: jenkins.service: Failed with result 'timeout'.
warning: error(s) occurred while switching to the new configuration
```
