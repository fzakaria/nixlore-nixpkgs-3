From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Sun, 17 Feb 2019 16:37:01 +0000
Message-ID: <55422.c464478578@nixpkgs.nixlore.dev>
In-Reply-To: <55422@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#issuecomment-464478578
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ethminer systemd service:
```
● ethminer.service - ethminer ethereum mining service
   Loaded: loaded (/nix/store/rdsc442ydk9xa67g2gll8iqi5v5l5my5-unit-ethminer.service/ethminer.service; enabled; vendor preset: enabled)
   Active: active (running) since Sun 2019-02-17 11:21:44 EST; 6min ago
 Main PID: 30801 (c5p7n314ffm0f8f)
    Tasks: 11 (limit: 4915)
   Memory: 73.8M
   CGroup: /system.slice/ethminer.service
           ├─30801 /nix/store/i82x3x0yiijkgyqkzh8ni87gspas0f48-bash-4.4-p23/bin/bash -e /nix/store/c5p7n314ffm0f8fgdc24vi4mzna9icr7-unit-script-ethminer-start
           └─30803 /nix/store/jbflf9xz40h5mia4sp8drsnb89by4r68-ethminer-0.18.0-alpha.3/bin/ethminer --farm-recheck 1000 --report-hashrate --cuda --api-port -3333 --pool stratum1+tcp://[REDACTED]

Feb 17 11:27:34 koko c5p7n314ffm0f8fgdc24vi4mzna9icr7-unit-script-ethminer-start[30801]:  m 11:27:34 .ethminer-wrapp 0:05 A2 53.55 Mh { cu0 26.70 | cu1 26.85 }
```

ethminer journal:
```
Feb 17 11:21:44 koko systemd[1]: Starting ethminer ethereum mining service...
Feb 17 11:21:44 koko c5p7n314ffm0f8fgdc24vi4mzna9icr7-unit-script-ethminer-start[30801]: ethminer 0.18.0-alpha.3
Feb 17 11:21:44 koko c5p7n314ffm0f8fgdc24vi4mzna9icr7-unit-script-ethminer-start[30801]: Build: linux/release/gnu
Feb 17 11:21:44 koko s5gg2q5xalifqmb9zqjcd36h3vb7cf1x-unit-script-ethminer-post-start[30802]: Power limit for GPU 00000000:01:00.0 was set to 112.00 W from 110.00 W.
Feb 17 11:21:44 koko s5gg2q5xalifqmb9zqjcd36h3vb7cf1x-unit-script-ethminer-post-start[30802]: All done.
Feb 17 11:21:44 koko systemd[1]: Started ethminer ethereum mining service.
Feb 17 11:21:44 koko c5p7n314ffm0f8fgdc24vi4mzna9icr7-unit-script-ethminer-start[30801]:  i 11:21:44 .ethminer-wrapp Configured pool eth-us-east1.nanopool.org:9999
Feb 17 11:21:44 koko c5p7n314ffm0f8fgdc24vi4mzna9icr7-unit-script-ethminer-start[30801]:  i 11:21:44 .ethminer-wrapp Api server listening on port 3333.
Feb 17 11:21:44 koko c5p7n314ffm0f8fgdc24vi4mzna9icr7-unit-script-ethminer-start[30801]:  i 11:21:44 .ethminer-wrapp Selected pool eth-us-east1.nanopool.org:9999
Feb 17 11:21:44 koko c5p7n314ffm0f8fgdc24vi4mzna9icr7-unit-script-ethminer-start[30801]:  i 11:21:44 .ethminer-wrapp Established connection to eth-us-east1.nanopool.org  [192.99.69.170:9999]
Feb 17 11:21:44 koko c5p7n314ffm0f8fgdc24vi4mzna9icr7-unit-script-ethminer-start[30801]:  i 11:21:44 .ethminer-wrapp Spinning up miners...
Feb 17 11:21:44 koko c5p7n314ffm0f8fgdc24vi4mzna9icr7-unit-script-ethminer-start[30801]: cu 11:21:44 cuda-0   Using Pci Id : 01:00.0 GeForce GTX 1070 (Compute 6.1) Memory : 7.93 GB
Feb 17 11:21:44 koko c5p7n314ffm0f8fgdc24vi4mzna9icr7-unit-script-ethminer-start[30801]:  i 11:21:44 .ethminer-wrapp Stratum mode : ETHPROXY Compatible
Feb 17 11:21:44 koko c5p7n314ffm0f8fgdc24vi4mzna9icr7-unit-script-ethminer-start[30801]:  i 11:21:44 .ethminer-wrapp Logged in!
Feb 17 11:21:44 koko c5p7n314ffm0f8fgdc24vi4mzna9icr7-unit-script-ethminer-start[30801]: cu 11:21:44 cuda-1   Using Pci Id : 02:00.0 GeForce GTX 1070 (Compute 6.1) Memory : 7.93 GB
Feb 17 11:21:44 koko c5p7n314ffm0f8fgdc24vi4mzna9icr7-unit-script-ethminer-start[30801]:  i 11:21:44 .ethminer-wrapp Epoch : 241 Difficulty : 10.00 Gh
Feb 17 11:21:46 koko c5p7n314ffm0f8fgdc24vi4mzna9icr7-unit-script-ethminer-start[30801]: cu 11:21:46 cuda-0   Generating DAG + Light : 2.93 GB
Feb 17 11:21:46 koko c5p7n314ffm0f8fgdc24vi4mzna9icr7-unit-script-ethminer-start[30801]: cu 11:21:46 cuda-1   Generating DAG + Light : 2.93 GB
Feb 17 11:21:48 koko c5p7n314ffm0f8fgdc24vi4mzna9icr7-unit-script-ethminer-start[30801]:  i 11:21:48 .ethminer-wrapp Job: f79ef197… eth-us-east1.nanopool.org  [192.99.69.170:9999]
Feb 17 11:21:55 koko c5p7n314ffm0f8fgdc24vi4mzna9icr7-unit-script-ethminer-start[30801]: cu 11:21:55 cuda-1   Generated DAG + Light in 9,180 ms. 5.00 GB left.
Feb 17 11:21:56 koko c5p7n314ffm0f8fgdc24vi4mzna9icr7-unit-script-ethminer-start[30801]: cu 11:21:56 cuda-0   Generated DAG + Light in 9,929 ms. 5.00 GB left.
Feb 17 11:22:04 koko c5p7n314ffm0f8fgdc24vi4mzna9icr7-unit-script-ethminer-start[30801]:  m 11:22:04 .ethminer-wrapp 0:00 A0 53.60 Mh { cu0 26.75 | cu1 26.85 }
```
```
$ ethminer --version
ethminer 0.18.0-alpha.3
Build: linux/release/gnu
```

@symphorien thanks for all your help. the program and service are now working with latest code built from source.  ready_for_review
