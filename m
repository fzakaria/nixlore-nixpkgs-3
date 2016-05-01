From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service Jenkins fails to start (timeout, killed by systemd)
Date: Sun, 01 May 2016 21:41:37 +0000
Message-ID: <14991.c216074614@nixpkgs.nixlore.dev>
In-Reply-To: <14991@nixpkgs.nixlore.dev>
References: <14991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14991#issuecomment-216074614
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems Jenkins is downloading some stuff which might take longer than the allowed timeout. In short, the timeout makes assumptions which are wrong. It is very much possible that multiple of such actions are responsible for an overall exceeding of the timeout. 

What is the global timeout which is killing the above script essentially? A correct timeout script should depend on the service being deployed. 

So, however the timeout works now, it most likely is completely broken. What is the point of a nice configuration management system, when all the configuration automation is broken? 

```
jenkins-start[21515]: INFO: Finished Download metadata. 7,372 ms
```

Additionally, there is the following log information (note the last line (!)):

```
May 01 23:34:20 nixos jenkins-start[21838]: INFO: Augmented all extensions
May 01 23:34:25 nixos jenkins-start[21838]: May 01, 2016 11:34:25 PM jenkins.InitReactorRunner$1 onAttained
May 01 23:34:25 nixos jenkins-start[21838]: INFO: Loaded all jobs
May 01 23:34:26 nixos jenkins-start[21838]: May 01, 2016 11:34:26 PM hudson.model.AsyncPeriodicWork$1 run
May 01 23:34:26 nixos jenkins-start[21838]: INFO: Started Download metadata
May 01 23:34:26 nixos jenkins-start[21838]: May 01, 2016 11:34:26 PM hudson.model.AsyncPeriodicWork$1 run
May 01 23:34:26 nixos jenkins-start[21838]: INFO: Finished Download metadata. 8 ms
May 01 23:34:26 nixos jenkins-start[21838]: May 01, 2016 11:34:26 PM org.jenkinsci.main.modules.sshd.SSHD start
May 01 23:34:26 nixos jenkins-start[21838]: INFO: Started SSHD at port 45415
May 01 23:34:26 nixos jenkins-start[21838]: May 01, 2016 11:34:26 PM jenkins.InitReactorRunner$1 onAttained
May 01 23:34:26 nixos jenkins-start[21838]: INFO: Completed initialization
May 01 23:34:26 nixos jenkins-start[21838]: May 01, 2016 11:34:26 PM jenkins.InitReactorRunner$1 onAttained
May 01 23:34:26 nixos jenkins-start[21838]: INFO: Started initialization
May 01 23:34:26 nixos jenkins-start[21838]: May 01, 2016 11:34:26 PM jenkins.InitReactorRunner$1 onAttained
May 01 23:34:26 nixos jenkins-start[21838]: INFO: Listed all plugins
May 01 23:34:26 nixos jenkins-start[21838]: May 01, 2016 11:34:26 PM jenkins.InitReactorRunner$1 onAttained
May 01 23:34:26 nixos jenkins-start[21838]: INFO: Prepared all plugins
May 01 23:34:26 nixos jenkins-start[21838]: May 01, 2016 11:34:26 PM jenkins.InitReactorRunner$1 onAttained
May 01 23:34:26 nixos jenkins-start[21838]: INFO: Started all plugins
May 01 23:34:26 nixos jenkins-start[21838]: May 01, 2016 11:34:26 PM jenkins.InitReactorRunner$1 onAttained
May 01 23:34:26 nixos jenkins-start[21838]: INFO: Augmented all extensions
May 01 23:34:26 nixos jenkins-start[21838]: May 01, 2016 11:34:26 PM jenkins.InitReactorRunner$1 onAttained
May 01 23:34:26 nixos jenkins-start[21838]: INFO: Loaded all jobs
May 01 23:34:26 nixos jenkins-start[21838]: May 01, 2016 11:34:26 PM jenkins.InitReactorRunner$1 onAttained
May 01 23:34:26 nixos jenkins-start[21838]: INFO: Completed initialization
May 01 23:34:27 nixos jenkins-start[21838]: May 01, 2016 11:34:26 PM hudson.WebAppMain$3 run
May 01 23:34:27 nixos jenkins-start[21838]: INFO: Jenkins is fully up and running
```

So, despite it is "fully up and running", it is killed shortly afterwards. Great!

This might also be related:

```
polkitd[18044]: Unregistered Authentication Agent for unix-process:21829:72007871 (system bus name :1.164, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8) (disconnected from bus)
```
