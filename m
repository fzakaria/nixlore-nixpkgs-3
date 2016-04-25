From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Service Jenkins fails to start (timeout, killed by systemd)
Date: Mon, 25 Apr 2016 22:05:54 +0000
Message-ID: <14991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14991
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixos-rebuild switch                                                                                                                                      
building Nix...
building the system configuration...
trace: warning: passing a comma-separated string for filesystem options is deprecated; use a list of strings instead. This will become a hard error in 16.09.
trace: warning: passing a comma-separated string for filesystem options is deprecated; use a list of strings instead. This will become a hard error in 16.09.
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
warning: the following units failed: jenkins.service

● jenkins.service - Jenkins Continuous Integration Server
   Loaded: loaded (/nix/store/ynj2nllwxjmib7absfwj0dwgkphnsphl-unit-jenkins.service/jenkins.service; bad; vendor preset: enabled)
   Active: failed (Result: timeout) since Tue 2016-04-26 00:01:17 CEST; 40ms ago
  Process: 4231 ExecStartPost=/nix/store/jgkrq62n5kg0cjxbhsnwf6v6kpaqf8fg-unit-script/bin/jenkins-post-start (code=killed, signal=TERM)
  Process: 4230 ExecStart=/nix/store/z1q7brjws210cl43jvw7g83p3fndriq0-unit-script/bin/jenkins-start (code=killed, signal=TERM)
  Process: 4225 ExecStartPre=/nix/store/zm7ys3hhbzgycfz58f0zh8a9dx5dz8w7-unit-script/bin/jenkins-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 4230 (code=killed, signal=TERM)

nixos jenkins-start[4230]: Apr 26, 2016 12:01:01 AM jenkins.InitReactorRunner$1 onAttained
nixos jenkins-start[4230]: INFO: Loaded all jobs
nixos jenkins-start[4230]: Apr 26, 2016 12:01:01 AM jenkins.InitReactorRunner$1 onAttained
nixos jenkins-start[4230]: INFO: Completed initialization
nixos jenkins-start[4230]: Apr 26, 2016 12:01:01 AM hudson.WebAppMain$3 run
nixos jenkins-start[4230]: INFO: Jenkins is fully up and running
nixos systemd[1]: jenkins.service: Start-post operation timed out. Stopping.
nixos systemd[1]: Failed to start Jenkins Continuous Integration Server.
nixos systemd[1]: jenkins.service: Unit entered failed state.
nixos systemd[1]: jenkins.service: Failed with result 'timeout'.
warning: error(s) occurred while switching to the new configuration
```

```
# relevant configuration
services.jenkins.enable = true;
services.jenkins.listenAddress = "localhost";
services.jenkins.prefix = "/jenkins";
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14991
