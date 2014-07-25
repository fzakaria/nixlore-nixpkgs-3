From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs tramp sudo does not work
Date: Fri, 25 Jul 2014 09:23:58 +0000
Message-ID: <3368.c50127054@nixpkgs.nixlore.dev>
In-Reply-To: <3368@nixpkgs.nixlore.dev>
References: <3368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3368#issuecomment-50127054
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the tramp debug file I get in `debug tramp/sudo root@localhost\* buffer when I configure tramp with

``` elisp
(add-to-list 'tramp-remote-path "/run/current-system/sw/bin")
(setq tramp-verbose 10)
```

``` log
11:16:11.243569 tramp-maybe-open-connection (3) # Opening connection for root@localhost using sudo...
11:16:11.244403 tramp-get-connection-property (7) # process-name nil
11:16:11.244486 tramp-get-connection-property (7) # process-buffer nil
11:16:11.245066 tramp-set-connection-property (7) # vector [sudo root localhost / nil]
11:16:11.245175 tramp-maybe-open-connection (6) # /bin/sh -i
11:16:11.245263 tramp-get-connection-property (7) # check-remote-echo nil
11:16:11.245347 tramp-get-connection-property (7) # check-remote-echo nil
11:16:11.245457 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:11.248948 tramp-accept-process-output (10) # 
#$ 
11:16:11.249051 tramp-get-connection-property (7) # check-remote-echo nil
11:16:11.249144 tramp-get-connection-property (7) # check-remote-echo nil
11:16:11.249235 tramp-wait-for-regexp (6) # 
#$ 
11:16:11.249329 tramp-get-file-property (8) #  gateway nil
11:16:11.249448 tramp-set-connection-property (7) # temp-file /tmp/tramp.28024eQu
11:16:11.249572 tramp-get-file-property (8) # / file-truename nil
11:16:11.249648 tramp-flush-file-property (8) # /
11:16:11.249779 tramp-get-file-property (8) # / file-truename nil
11:16:11.249854 tramp-flush-file-property (8) # /
11:16:11.249960 tramp-get-file-property (8) # / file-truename nil
11:16:11.250038 tramp-flush-file-property (8) # /
11:16:11.250149 tramp-get-file-property (8) # / file-truename nil
11:16:11.250223 tramp-flush-file-property (8) # /
11:16:11.250326 tramp-get-file-property (8) # / file-truename nil
11:16:11.250419 tramp-flush-file-property (8) # /
11:16:11.250522 tramp-get-file-property (8) # / file-truename nil
11:16:11.250594 tramp-flush-file-property (8) # /
11:16:11.250837 tramp-maybe-open-connection (3) # Sending command `exec sudo -u root -s -H -p Password:'
11:16:11.250961 tramp-get-connection-property (7) # process-name nil
11:16:11.251087 tramp-get-connection-property (7) # remote-echo nil
11:16:11.251179 tramp-send-command (6) # exec sudo -u root -s -H -p Password:
11:16:11.251246 tramp-get-connection-property (7) # process-name nil
11:16:11.251329 tramp-get-connection-property (7) # chunksize nil
11:16:11.251405 tramp-set-connection-property (7) # last-cmd-time (21458 8283 251372 345000)
11:16:11.251478 tramp-send-string (10) # exec sudo -u root -s -H -p Password:
11:16:11.251544 tramp-get-connection-property (7) # process-buffer nil
11:16:11.251701 tramp-set-connection-property (7) # first-password-request t
11:16:11.251980 tramp-process-actions (3) # Waiting for prompts from remote shell
11:16:11.252133 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:11.254457 tramp-accept-process-output (10) # 
Password:
11:16:11.254791 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:11.255187 tramp-get-connection-property (7) # check-remote-echo nil
11:16:11.255553 tramp-get-connection-property (7) # check-remote-echo nil
11:16:11.255874 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:11.256225 tramp-get-connection-property (7) # check-remote-echo nil
11:16:11.256537 tramp-get-connection-property (7) # check-remote-echo nil
11:16:11.256849 tramp-process-one-action (5) # Call `tramp-action-password'
11:16:11.257204 tramp-get-connection-property (7) # check-remote-echo nil
11:16:11.257533 tramp-get-connection-property (7) # check-remote-echo nil
11:16:11.258205 tramp-action-password (3) # Sending Password
11:16:11.258442 tramp-get-connection-property (7) # check-remote-echo nil
11:16:11.258653 tramp-get-connection-property (7) # check-remote-echo nil
11:16:11.258898 tramp-get-connection-property (7) # first-password-request t
11:16:11.259313 tramp-get-connection-property (7) # first-password-request t
11:16:16.151563 tramp-set-connection-property (7) # first-password-request nil
11:16:16.152013 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:16.152405 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.152721 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.153065 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:16.153403 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.153717 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.154011 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:16.154427 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.154755 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.155063 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:16.155460 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.155777 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.156075 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:16.156419 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.156796 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.157106 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:16.157453 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.157766 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.158068 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:16.158440 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.158766 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.159065 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:16.159429 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:16.160533 tramp-accept-process-output (10) # 

11:16:16.160833 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:16.161208 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.161546 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.161864 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:16.162212 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.162576 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.162917 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:16.163291 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.163578 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.163792 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:16.164162 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.164311 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.164384 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:16.164464 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.164542 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.164617 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:16.164699 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.164777 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.164849 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:16.164930 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.165009 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.165080 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:16.165166 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.165243 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.165315 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:16.165396 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.165475 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.165552 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:16.165659 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:16.181848 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:16.182060 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:16.182289 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.196907 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.197057 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:16.197180 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.197261 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.197344 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:16.197425 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.197497 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.197574 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:16.197649 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.197724 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.197794 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:16.197869 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.197945 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.198019 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:16.198096 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.198176 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.198245 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:16.198320 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.198395 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.198463 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:16.198538 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.198612 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.198679 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:16.198752 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.198825 tramp-get-connection-property (7) # check-remote-echo nil
11:16:16.198892 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:16.198968 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:17.199676 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:17.200075 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:17.200494 tramp-get-connection-property (7) # check-remote-echo nil
11:16:17.200821 tramp-get-connection-property (7) # check-remote-echo nil
11:16:17.201229 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:17.201555 tramp-get-connection-property (7) # check-remote-echo nil
11:16:17.201873 tramp-get-connection-property (7) # check-remote-echo nil
11:16:17.202208 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:17.202551 tramp-get-connection-property (7) # check-remote-echo nil
11:16:17.202863 tramp-get-connection-property (7) # check-remote-echo nil
11:16:17.203206 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:17.203629 tramp-get-connection-property (7) # check-remote-echo nil
11:16:17.203947 tramp-get-connection-property (7) # check-remote-echo nil
11:16:17.204259 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:17.204335 tramp-get-connection-property (7) # check-remote-echo nil
11:16:17.204409 tramp-get-connection-property (7) # check-remote-echo nil
11:16:17.204486 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:17.204562 tramp-get-connection-property (7) # check-remote-echo nil
11:16:17.204637 tramp-get-connection-property (7) # check-remote-echo nil
11:16:17.204707 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:17.204782 tramp-get-connection-property (7) # check-remote-echo nil
11:16:17.204855 tramp-get-connection-property (7) # check-remote-echo nil
11:16:17.204924 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:17.205002 tramp-get-connection-property (7) # check-remote-echo nil
11:16:17.205075 tramp-get-connection-property (7) # check-remote-echo nil
11:16:17.205145 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:17.205220 tramp-get-connection-property (7) # check-remote-echo nil
11:16:17.205295 tramp-get-connection-property (7) # check-remote-echo nil
11:16:17.205364 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:17.205443 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:18.206225 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:18.206624 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:18.206960 tramp-get-connection-property (7) # check-remote-echo nil
11:16:18.207304 tramp-get-connection-property (7) # check-remote-echo nil
11:16:18.207700 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:18.208019 tramp-get-connection-property (7) # check-remote-echo nil
11:16:18.208352 tramp-get-connection-property (7) # check-remote-echo nil
11:16:18.208679 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:18.209024 tramp-get-connection-property (7) # check-remote-echo nil
11:16:18.209346 tramp-get-connection-property (7) # check-remote-echo nil
11:16:18.209673 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:18.209996 tramp-get-connection-property (7) # check-remote-echo nil
11:16:18.210318 tramp-get-connection-property (7) # check-remote-echo nil
11:16:18.210616 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:18.210930 tramp-get-connection-property (7) # check-remote-echo nil
11:16:18.211250 tramp-get-connection-property (7) # check-remote-echo nil
11:16:18.211593 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:18.211913 tramp-get-connection-property (7) # check-remote-echo nil
11:16:18.212242 tramp-get-connection-property (7) # check-remote-echo nil
11:16:18.212526 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:18.212842 tramp-get-connection-property (7) # check-remote-echo nil
11:16:18.213240 tramp-get-connection-property (7) # check-remote-echo nil
11:16:18.213534 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:18.213853 tramp-get-connection-property (7) # check-remote-echo nil
11:16:18.214247 tramp-get-connection-property (7) # check-remote-echo nil
11:16:18.214329 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:18.214415 tramp-get-connection-property (7) # check-remote-echo nil
11:16:18.214487 tramp-get-connection-property (7) # check-remote-echo nil
11:16:18.214555 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:18.214634 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:19.215376 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:19.215768 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:19.216147 tramp-get-connection-property (7) # check-remote-echo nil
11:16:19.216554 tramp-get-connection-property (7) # check-remote-echo nil
11:16:19.217373 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:19.217712 tramp-get-connection-property (7) # check-remote-echo nil
11:16:19.218027 tramp-get-connection-property (7) # check-remote-echo nil
11:16:19.218360 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:19.219201 tramp-get-connection-property (7) # check-remote-echo nil
11:16:19.219541 tramp-get-connection-property (7) # check-remote-echo nil
11:16:19.219884 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:19.220216 tramp-get-connection-property (7) # check-remote-echo nil
11:16:19.220987 tramp-get-connection-property (7) # check-remote-echo nil
11:16:19.221339 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:19.221660 tramp-get-connection-property (7) # check-remote-echo nil
11:16:19.221972 tramp-get-connection-property (7) # check-remote-echo nil
11:16:19.222297 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:19.223287 tramp-get-connection-property (7) # check-remote-echo nil
11:16:19.223758 tramp-get-connection-property (7) # check-remote-echo nil
11:16:19.224223 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:19.224360 tramp-get-connection-property (7) # check-remote-echo nil
11:16:19.224572 tramp-get-connection-property (7) # check-remote-echo nil
11:16:19.224653 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:19.224729 tramp-get-connection-property (7) # check-remote-echo nil
11:16:19.224802 tramp-get-connection-property (7) # check-remote-echo nil
11:16:19.224869 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:19.224942 tramp-get-connection-property (7) # check-remote-echo nil
11:16:19.225013 tramp-get-connection-property (7) # check-remote-echo nil
11:16:19.225080 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:19.225160 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:20.225780 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:20.226235 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:20.226575 tramp-get-connection-property (7) # check-remote-echo nil
11:16:20.226974 tramp-get-connection-property (7) # check-remote-echo nil
11:16:20.227404 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:20.227734 tramp-get-connection-property (7) # check-remote-echo nil
11:16:20.228038 tramp-get-connection-property (7) # check-remote-echo nil
11:16:20.228371 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:20.228709 tramp-get-connection-property (7) # check-remote-echo nil
11:16:20.229011 tramp-get-connection-property (7) # check-remote-echo nil
11:16:20.229355 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:20.229664 tramp-get-connection-property (7) # check-remote-echo nil
11:16:20.229968 tramp-get-connection-property (7) # check-remote-echo nil
11:16:20.230277 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:20.230586 tramp-get-connection-property (7) # check-remote-echo nil
11:16:20.230889 tramp-get-connection-property (7) # check-remote-echo nil
11:16:20.231206 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:20.231518 tramp-get-connection-property (7) # check-remote-echo nil
11:16:20.231824 tramp-get-connection-property (7) # check-remote-echo nil
11:16:20.232104 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:20.232503 tramp-get-connection-property (7) # check-remote-echo nil
11:16:20.232978 tramp-get-connection-property (7) # check-remote-echo nil
11:16:20.234088 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:20.234306 tramp-get-connection-property (7) # check-remote-echo nil
11:16:20.234378 tramp-get-connection-property (7) # check-remote-echo nil
11:16:20.234443 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:20.234515 tramp-get-connection-property (7) # check-remote-echo nil
11:16:20.234586 tramp-get-connection-property (7) # check-remote-echo nil
11:16:20.234651 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:20.234729 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:21.235434 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:21.235818 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:21.236189 tramp-get-connection-property (7) # check-remote-echo nil
11:16:21.236515 tramp-get-connection-property (7) # check-remote-echo nil
11:16:21.236912 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:21.237259 tramp-get-connection-property (7) # check-remote-echo nil
11:16:21.237573 tramp-get-connection-property (7) # check-remote-echo nil
11:16:21.237931 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:21.238303 tramp-get-connection-property (7) # check-remote-echo nil
11:16:21.238613 tramp-get-connection-property (7) # check-remote-echo nil
11:16:21.238949 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:21.239322 tramp-get-connection-property (7) # check-remote-echo nil
11:16:21.239636 tramp-get-connection-property (7) # check-remote-echo nil
11:16:21.239934 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:21.240268 tramp-get-connection-property (7) # check-remote-echo nil
11:16:21.240586 tramp-get-connection-property (7) # check-remote-echo nil
11:16:21.240900 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:21.241241 tramp-get-connection-property (7) # check-remote-echo nil
11:16:21.241557 tramp-get-connection-property (7) # check-remote-echo nil
11:16:21.254025 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:21.254179 tramp-get-connection-property (7) # check-remote-echo nil
11:16:21.254261 tramp-get-connection-property (7) # check-remote-echo nil
11:16:21.254338 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:21.254419 tramp-get-connection-property (7) # check-remote-echo nil
11:16:21.254494 tramp-get-connection-property (7) # check-remote-echo nil
11:16:21.254563 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:21.254637 tramp-get-connection-property (7) # check-remote-echo nil
11:16:21.254712 tramp-get-connection-property (7) # check-remote-echo nil
11:16:21.254778 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:21.254854 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:22.255500 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:22.255882 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:22.256275 tramp-get-connection-property (7) # check-remote-echo nil
11:16:22.256613 tramp-get-connection-property (7) # check-remote-echo nil
11:16:22.257000 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:22.257333 tramp-get-connection-property (7) # check-remote-echo nil
11:16:22.257642 tramp-get-connection-property (7) # check-remote-echo nil
11:16:22.257962 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:22.258337 tramp-get-connection-property (7) # check-remote-echo nil
11:16:22.258644 tramp-get-connection-property (7) # check-remote-echo nil
11:16:22.258976 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:22.259479 tramp-get-connection-property (7) # check-remote-echo nil
11:16:22.259845 tramp-get-connection-property (7) # check-remote-echo nil
11:16:22.260314 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:22.260646 tramp-get-connection-property (7) # check-remote-echo nil
11:16:22.260959 tramp-get-connection-property (7) # check-remote-echo nil
11:16:22.261288 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:22.261612 tramp-get-connection-property (7) # check-remote-echo nil
11:16:22.261920 tramp-get-connection-property (7) # check-remote-echo nil
11:16:22.262218 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:22.262536 tramp-get-connection-property (7) # check-remote-echo nil
11:16:22.262878 tramp-get-connection-property (7) # check-remote-echo nil
11:16:22.263180 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:22.263497 tramp-get-connection-property (7) # check-remote-echo nil
11:16:22.263806 tramp-get-connection-property (7) # check-remote-echo nil
11:16:22.264226 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:22.264322 tramp-get-connection-property (7) # check-remote-echo nil
11:16:22.264397 tramp-get-connection-property (7) # check-remote-echo nil
11:16:22.264466 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:22.264543 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:23.265174 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:23.265566 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:23.265904 tramp-get-connection-property (7) # check-remote-echo nil
11:16:23.266245 tramp-get-connection-property (7) # check-remote-echo nil
11:16:23.266633 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:23.266954 tramp-get-connection-property (7) # check-remote-echo nil
11:16:23.267279 tramp-get-connection-property (7) # check-remote-echo nil
11:16:23.267599 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:23.267937 tramp-get-connection-property (7) # check-remote-echo nil
11:16:23.268255 tramp-get-connection-property (7) # check-remote-echo nil
11:16:23.268582 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:23.268900 tramp-get-connection-property (7) # check-remote-echo nil
11:16:23.269222 tramp-get-connection-property (7) # check-remote-echo nil
11:16:23.269518 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:23.269831 tramp-get-connection-property (7) # check-remote-echo nil
11:16:23.270145 tramp-get-connection-property (7) # check-remote-echo nil
11:16:23.270459 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:23.270773 tramp-get-connection-property (7) # check-remote-echo nil
11:16:23.271080 tramp-get-connection-property (7) # check-remote-echo nil
11:16:23.271383 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:23.271698 tramp-get-connection-property (7) # check-remote-echo nil
11:16:23.272006 tramp-get-connection-property (7) # check-remote-echo nil
11:16:23.272304 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:23.272625 tramp-get-connection-property (7) # check-remote-echo nil
11:16:23.272931 tramp-get-connection-property (7) # check-remote-echo nil
11:16:23.273224 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:23.273538 tramp-get-connection-property (7) # check-remote-echo nil
11:16:23.273843 tramp-get-connection-property (7) # check-remote-echo nil
11:16:23.274164 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:23.274307 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:24.274900 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:24.275357 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:24.275696 tramp-get-connection-property (7) # check-remote-echo nil
11:16:24.276055 tramp-get-connection-property (7) # check-remote-echo nil
11:16:24.276465 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:24.276786 tramp-get-connection-property (7) # check-remote-echo nil
11:16:24.277097 tramp-get-connection-property (7) # check-remote-echo nil
11:16:24.277434 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:24.277772 tramp-get-connection-property (7) # check-remote-echo nil
11:16:24.278071 tramp-get-connection-property (7) # check-remote-echo nil
11:16:24.278411 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:24.278726 tramp-get-connection-property (7) # check-remote-echo nil
11:16:24.279034 tramp-get-connection-property (7) # check-remote-echo nil
11:16:24.279344 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:24.279656 tramp-get-connection-property (7) # check-remote-echo nil
11:16:24.279958 tramp-get-connection-property (7) # check-remote-echo nil
11:16:24.280414 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:24.280745 tramp-get-connection-property (7) # check-remote-echo nil
11:16:24.281056 tramp-get-connection-property (7) # check-remote-echo nil
11:16:24.281352 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:24.281665 tramp-get-connection-property (7) # check-remote-echo nil
11:16:24.281972 tramp-get-connection-property (7) # check-remote-echo nil
11:16:24.282268 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:24.282583 tramp-get-connection-property (7) # check-remote-echo nil
11:16:24.282888 tramp-get-connection-property (7) # check-remote-echo nil
11:16:24.283183 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:24.283494 tramp-get-connection-property (7) # check-remote-echo nil
11:16:24.283796 tramp-get-connection-property (7) # check-remote-echo nil
11:16:24.284073 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:24.284292 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:25.284892 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:25.285336 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:25.285671 tramp-get-connection-property (7) # check-remote-echo nil
11:16:25.285995 tramp-get-connection-property (7) # check-remote-echo nil
11:16:25.286397 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:25.286717 tramp-get-connection-property (7) # check-remote-echo nil
11:16:25.287023 tramp-get-connection-property (7) # check-remote-echo nil
11:16:25.287356 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:25.287698 tramp-get-connection-property (7) # check-remote-echo nil
11:16:25.287997 tramp-get-connection-property (7) # check-remote-echo nil
11:16:25.288343 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:25.288689 tramp-get-connection-property (7) # check-remote-echo nil
11:16:25.288992 tramp-get-connection-property (7) # check-remote-echo nil
11:16:25.289303 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:25.289614 tramp-get-connection-property (7) # check-remote-echo nil
11:16:25.289919 tramp-get-connection-property (7) # check-remote-echo nil
11:16:25.290236 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:25.290553 tramp-get-connection-property (7) # check-remote-echo nil
11:16:25.290860 tramp-get-connection-property (7) # check-remote-echo nil
11:16:25.291151 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:25.291467 tramp-get-connection-property (7) # check-remote-echo nil
11:16:25.291772 tramp-get-connection-property (7) # check-remote-echo nil
11:16:25.292050 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:25.292381 tramp-get-connection-property (7) # check-remote-echo nil
11:16:25.292686 tramp-get-connection-property (7) # check-remote-echo nil
11:16:25.292965 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:25.293285 tramp-get-connection-property (7) # check-remote-echo nil
11:16:25.293586 tramp-get-connection-property (7) # check-remote-echo nil
11:16:25.293866 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:25.294225 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:26.294828 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:26.295272 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:26.295609 tramp-get-connection-property (7) # check-remote-echo nil
11:16:26.295933 tramp-get-connection-property (7) # check-remote-echo nil
11:16:26.296332 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:26.296655 tramp-get-connection-property (7) # check-remote-echo nil
11:16:26.296958 tramp-get-connection-property (7) # check-remote-echo nil
11:16:26.297289 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:26.297633 tramp-get-connection-property (7) # check-remote-echo nil
11:16:26.298061 tramp-get-connection-property (7) # check-remote-echo nil
11:16:26.298417 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:26.298725 tramp-get-connection-property (7) # check-remote-echo nil
11:16:26.299029 tramp-get-connection-property (7) # check-remote-echo nil
11:16:26.299343 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:26.299652 tramp-get-connection-property (7) # check-remote-echo nil
11:16:26.299957 tramp-get-connection-property (7) # check-remote-echo nil
11:16:26.300275 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:26.300586 tramp-get-connection-property (7) # check-remote-echo nil
11:16:26.300899 tramp-get-connection-property (7) # check-remote-echo nil
11:16:26.301202 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:26.301529 tramp-get-connection-property (7) # check-remote-echo nil
11:16:26.301872 tramp-get-connection-property (7) # check-remote-echo nil
11:16:26.302194 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:26.302525 tramp-get-connection-property (7) # check-remote-echo nil
11:16:26.302837 tramp-get-connection-property (7) # check-remote-echo nil
11:16:26.303141 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:26.303459 tramp-get-connection-property (7) # check-remote-echo nil
11:16:26.303775 tramp-get-connection-property (7) # check-remote-echo nil
11:16:26.304062 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:26.304291 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:27.304896 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:27.305339 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:27.305688 tramp-get-connection-property (7) # check-remote-echo nil
11:16:27.322072 tramp-get-connection-property (7) # check-remote-echo nil
11:16:27.322221 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:27.322308 tramp-get-connection-property (7) # check-remote-echo nil
11:16:27.322388 tramp-get-connection-property (7) # check-remote-echo nil
11:16:27.322470 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:27.322551 tramp-get-connection-property (7) # check-remote-echo nil
11:16:27.322622 tramp-get-connection-property (7) # check-remote-echo nil
11:16:27.322700 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:27.322777 tramp-get-connection-property (7) # check-remote-echo nil
11:16:27.322850 tramp-get-connection-property (7) # check-remote-echo nil
11:16:27.322921 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:27.322998 tramp-get-connection-property (7) # check-remote-echo nil
11:16:27.323072 tramp-get-connection-property (7) # check-remote-echo nil
11:16:27.323150 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:27.323225 tramp-get-connection-property (7) # check-remote-echo nil
11:16:27.323300 tramp-get-connection-property (7) # check-remote-echo nil
11:16:27.323368 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:27.323442 tramp-get-connection-property (7) # check-remote-echo nil
11:16:27.323515 tramp-get-connection-property (7) # check-remote-echo nil
11:16:27.323582 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:27.323655 tramp-get-connection-property (7) # check-remote-echo nil
11:16:27.323726 tramp-get-connection-property (7) # check-remote-echo nil
11:16:27.323792 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:27.323866 tramp-get-connection-property (7) # check-remote-echo nil
11:16:27.323937 tramp-get-connection-property (7) # check-remote-echo nil
11:16:27.324003 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:27.324078 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:28.324713 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:28.325092 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:28.325497 tramp-get-connection-property (7) # check-remote-echo nil
11:16:28.325859 tramp-get-connection-property (7) # check-remote-echo nil
11:16:28.326269 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:28.326593 tramp-get-connection-property (7) # check-remote-echo nil
11:16:28.326903 tramp-get-connection-property (7) # check-remote-echo nil
11:16:28.327242 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:28.327578 tramp-get-connection-property (7) # check-remote-echo nil
11:16:28.327879 tramp-get-connection-property (7) # check-remote-echo nil
11:16:28.328224 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:28.328535 tramp-get-connection-property (7) # check-remote-echo nil
11:16:28.328840 tramp-get-connection-property (7) # check-remote-echo nil
11:16:28.329146 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:28.329463 tramp-get-connection-property (7) # check-remote-echo nil
11:16:28.329771 tramp-get-connection-property (7) # check-remote-echo nil
11:16:28.330076 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:28.330409 tramp-get-connection-property (7) # check-remote-echo nil
11:16:28.330713 tramp-get-connection-property (7) # check-remote-echo nil
11:16:28.331009 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:28.331469 tramp-get-connection-property (7) # check-remote-echo nil
11:16:28.331791 tramp-get-connection-property (7) # check-remote-echo nil
11:16:28.332073 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:28.332405 tramp-get-connection-property (7) # check-remote-echo nil
11:16:28.332712 tramp-get-connection-property (7) # check-remote-echo nil
11:16:28.332997 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:28.333316 tramp-get-connection-property (7) # check-remote-echo nil
11:16:28.333620 tramp-get-connection-property (7) # check-remote-echo nil
11:16:28.333901 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:28.334252 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:29.334881 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:29.335330 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:29.335677 tramp-get-connection-property (7) # check-remote-echo nil
11:16:29.335992 tramp-get-connection-property (7) # check-remote-echo nil
11:16:29.336395 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:29.336724 tramp-get-connection-property (7) # check-remote-echo nil
11:16:29.337036 tramp-get-connection-property (7) # check-remote-echo nil
11:16:29.337375 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:29.337709 tramp-get-connection-property (7) # check-remote-echo nil
11:16:29.338013 tramp-get-connection-property (7) # check-remote-echo nil
11:16:29.338359 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:29.338705 tramp-get-connection-property (7) # check-remote-echo nil
11:16:29.339019 tramp-get-connection-property (7) # check-remote-echo nil
11:16:29.339325 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:29.339638 tramp-get-connection-property (7) # check-remote-echo nil
11:16:29.339947 tramp-get-connection-property (7) # check-remote-echo nil
11:16:29.340269 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:29.340589 tramp-get-connection-property (7) # check-remote-echo nil
11:16:29.340895 tramp-get-connection-property (7) # check-remote-echo nil
11:16:29.341194 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:29.341516 tramp-get-connection-property (7) # check-remote-echo nil
11:16:29.341820 tramp-get-connection-property (7) # check-remote-echo nil
11:16:29.342105 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:29.342429 tramp-get-connection-property (7) # check-remote-echo nil
11:16:29.342732 tramp-get-connection-property (7) # check-remote-echo nil
11:16:29.343015 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:29.343336 tramp-get-connection-property (7) # check-remote-echo nil
11:16:29.343642 tramp-get-connection-property (7) # check-remote-echo nil
11:16:29.343915 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:29.344253 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:30.344925 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:30.345367 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:30.345712 tramp-get-connection-property (7) # check-remote-echo nil
11:16:30.346027 tramp-get-connection-property (7) # check-remote-echo nil
11:16:30.346436 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:30.346760 tramp-get-connection-property (7) # check-remote-echo nil
11:16:30.347063 tramp-get-connection-property (7) # check-remote-echo nil
11:16:30.347512 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:30.347862 tramp-get-connection-property (7) # check-remote-echo nil
11:16:30.348177 tramp-get-connection-property (7) # check-remote-echo nil
11:16:30.348510 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:30.348825 tramp-get-connection-property (7) # check-remote-echo nil
11:16:30.349148 tramp-get-connection-property (7) # check-remote-echo nil
11:16:30.349441 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:30.349751 tramp-get-connection-property (7) # check-remote-echo nil
11:16:30.350057 tramp-get-connection-property (7) # check-remote-echo nil
11:16:30.350378 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:30.350697 tramp-get-connection-property (7) # check-remote-echo nil
11:16:30.351002 tramp-get-connection-property (7) # check-remote-echo nil
11:16:30.351295 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:30.351612 tramp-get-connection-property (7) # check-remote-echo nil
11:16:30.351944 tramp-get-connection-property (7) # check-remote-echo nil
11:16:30.352251 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:30.352562 tramp-get-connection-property (7) # check-remote-echo nil
11:16:30.352864 tramp-get-connection-property (7) # check-remote-echo nil
11:16:30.353164 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:30.353472 tramp-get-connection-property (7) # check-remote-echo nil
11:16:30.353780 tramp-get-connection-property (7) # check-remote-echo nil
11:16:30.354063 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:30.354292 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:31.354877 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:31.355325 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:31.355676 tramp-get-connection-property (7) # check-remote-echo nil
11:16:31.355993 tramp-get-connection-property (7) # check-remote-echo nil
11:16:31.356402 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:31.356721 tramp-get-connection-property (7) # check-remote-echo nil
11:16:31.357031 tramp-get-connection-property (7) # check-remote-echo nil
11:16:31.357376 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:31.357709 tramp-get-connection-property (7) # check-remote-echo nil
11:16:31.358013 tramp-get-connection-property (7) # check-remote-echo nil
11:16:31.358355 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:31.358668 tramp-get-connection-property (7) # check-remote-echo nil
11:16:31.358978 tramp-get-connection-property (7) # check-remote-echo nil
11:16:31.359288 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:31.359607 tramp-get-connection-property (7) # check-remote-echo nil
11:16:31.359911 tramp-get-connection-property (7) # check-remote-echo nil
11:16:31.360231 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:31.360556 tramp-get-connection-property (7) # check-remote-echo nil
11:16:31.360858 tramp-get-connection-property (7) # check-remote-echo nil
11:16:31.361158 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:31.361475 tramp-get-connection-property (7) # check-remote-echo nil
11:16:31.361781 tramp-get-connection-property (7) # check-remote-echo nil
11:16:31.362067 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:31.362390 tramp-get-connection-property (7) # check-remote-echo nil
11:16:31.362700 tramp-get-connection-property (7) # check-remote-echo nil
11:16:31.362978 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:31.363302 tramp-get-connection-property (7) # check-remote-echo nil
11:16:31.363671 tramp-get-connection-property (7) # check-remote-echo nil
11:16:31.364025 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:31.364287 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:32.364840 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:32.365264 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:32.365614 tramp-get-connection-property (7) # check-remote-echo nil
11:16:32.365964 tramp-get-connection-property (7) # check-remote-echo nil
11:16:32.366378 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:32.366703 tramp-get-connection-property (7) # check-remote-echo nil
11:16:32.367010 tramp-get-connection-property (7) # check-remote-echo nil
11:16:32.367350 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:32.367684 tramp-get-connection-property (7) # check-remote-echo nil
11:16:32.367994 tramp-get-connection-property (7) # check-remote-echo nil
11:16:32.368331 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:32.368639 tramp-get-connection-property (7) # check-remote-echo nil
11:16:32.368951 tramp-get-connection-property (7) # check-remote-echo nil
11:16:32.369257 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:32.369577 tramp-get-connection-property (7) # check-remote-echo nil
11:16:32.369879 tramp-get-connection-property (7) # check-remote-echo nil
11:16:32.370208 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:32.370539 tramp-get-connection-property (7) # check-remote-echo nil
11:16:32.370851 tramp-get-connection-property (7) # check-remote-echo nil
11:16:32.371162 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:32.371494 tramp-get-connection-property (7) # check-remote-echo nil
11:16:32.371808 tramp-get-connection-property (7) # check-remote-echo nil
11:16:32.372099 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:32.372437 tramp-get-connection-property (7) # check-remote-echo nil
11:16:32.372752 tramp-get-connection-property (7) # check-remote-echo nil
11:16:32.384416 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:32.384533 tramp-get-connection-property (7) # check-remote-echo nil
11:16:32.384617 tramp-get-connection-property (7) # check-remote-echo nil
11:16:32.384688 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:32.384765 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:33.385418 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:33.385800 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:33.386170 tramp-get-connection-property (7) # check-remote-echo nil
11:16:33.386488 tramp-get-connection-property (7) # check-remote-echo nil
11:16:33.386880 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:33.387211 tramp-get-connection-property (7) # check-remote-echo nil
11:16:33.387516 tramp-get-connection-property (7) # check-remote-echo nil
11:16:33.387839 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:33.388190 tramp-get-connection-property (7) # check-remote-echo nil
11:16:33.388492 tramp-get-connection-property (7) # check-remote-echo nil
11:16:33.388815 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:33.389175 tramp-get-connection-property (7) # check-remote-echo nil
11:16:33.389482 tramp-get-connection-property (7) # check-remote-echo nil
11:16:33.389771 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:33.390083 tramp-get-connection-property (7) # check-remote-echo nil
11:16:33.390403 tramp-get-connection-property (7) # check-remote-echo nil
11:16:33.390708 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:33.391026 tramp-get-connection-property (7) # check-remote-echo nil
11:16:33.391351 tramp-get-connection-property (7) # check-remote-echo nil
11:16:33.391636 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:33.391948 tramp-get-connection-property (7) # check-remote-echo nil
11:16:33.392265 tramp-get-connection-property (7) # check-remote-echo nil
11:16:33.392551 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:33.392861 tramp-get-connection-property (7) # check-remote-echo nil
11:16:33.393177 tramp-get-connection-property (7) # check-remote-echo nil
11:16:33.393461 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:33.393772 tramp-get-connection-property (7) # check-remote-echo nil
11:16:33.394073 tramp-get-connection-property (7) # check-remote-echo nil
11:16:33.394282 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:33.394359 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:34.394951 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:34.395400 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:34.395738 tramp-get-connection-property (7) # check-remote-echo nil
11:16:34.396064 tramp-get-connection-property (7) # check-remote-echo nil
11:16:34.396469 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:34.396787 tramp-get-connection-property (7) # check-remote-echo nil
11:16:34.397094 tramp-get-connection-property (7) # check-remote-echo nil
11:16:34.397429 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:34.397881 tramp-get-connection-property (7) # check-remote-echo nil
11:16:34.398226 tramp-get-connection-property (7) # check-remote-echo nil
11:16:34.398559 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:34.398875 tramp-get-connection-property (7) # check-remote-echo nil
11:16:34.399194 tramp-get-connection-property (7) # check-remote-echo nil
11:16:34.399490 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:34.399809 tramp-get-connection-property (7) # check-remote-echo nil
11:16:34.400111 tramp-get-connection-property (7) # check-remote-echo nil
11:16:34.400435 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:34.400752 tramp-get-connection-property (7) # check-remote-echo nil
11:16:34.401057 tramp-get-connection-property (7) # check-remote-echo nil
11:16:34.401360 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:34.401676 tramp-get-connection-property (7) # check-remote-echo nil
11:16:34.402021 tramp-get-connection-property (7) # check-remote-echo nil
11:16:34.402322 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:34.402635 tramp-get-connection-property (7) # check-remote-echo nil
11:16:34.402947 tramp-get-connection-property (7) # check-remote-echo nil
11:16:34.403238 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:34.403552 tramp-get-connection-property (7) # check-remote-echo nil
11:16:34.403853 tramp-get-connection-property (7) # check-remote-echo nil
11:16:34.404181 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:34.404313 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:35.404911 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:35.405370 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:35.405714 tramp-get-connection-property (7) # check-remote-echo nil
11:16:35.406039 tramp-get-connection-property (7) # check-remote-echo nil
11:16:35.406447 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:35.406769 tramp-get-connection-property (7) # check-remote-echo nil
11:16:35.407082 tramp-get-connection-property (7) # check-remote-echo nil
11:16:35.407417 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:35.407758 tramp-get-connection-property (7) # check-remote-echo nil
11:16:35.408065 tramp-get-connection-property (7) # check-remote-echo nil
11:16:35.408402 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:35.408724 tramp-get-connection-property (7) # check-remote-echo nil
11:16:35.409029 tramp-get-connection-property (7) # check-remote-echo nil
11:16:35.409343 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:35.409657 tramp-get-connection-property (7) # check-remote-echo nil
11:16:35.409960 tramp-get-connection-property (7) # check-remote-echo nil
11:16:35.410286 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:35.410601 tramp-get-connection-property (7) # check-remote-echo nil
11:16:35.410915 tramp-get-connection-property (7) # check-remote-echo nil
11:16:35.411218 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:35.411536 tramp-get-connection-property (7) # check-remote-echo nil
11:16:35.411843 tramp-get-connection-property (7) # check-remote-echo nil
11:16:35.412137 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:35.412458 tramp-get-connection-property (7) # check-remote-echo nil
11:16:35.412760 tramp-get-connection-property (7) # check-remote-echo nil
11:16:35.413039 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:35.413366 tramp-get-connection-property (7) # check-remote-echo nil
11:16:35.413673 tramp-get-connection-property (7) # check-remote-echo nil
11:16:35.413973 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:35.414304 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:36.414875 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:36.415309 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:36.415649 tramp-get-connection-property (7) # check-remote-echo nil
11:16:36.416008 tramp-get-connection-property (7) # check-remote-echo nil
11:16:36.416421 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:36.416740 tramp-get-connection-property (7) # check-remote-echo nil
11:16:36.417053 tramp-get-connection-property (7) # check-remote-echo nil
11:16:36.417389 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:36.417733 tramp-get-connection-property (7) # check-remote-echo nil
11:16:36.418032 tramp-get-connection-property (7) # check-remote-echo nil
11:16:36.418371 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:36.418691 tramp-get-connection-property (7) # check-remote-echo nil
11:16:36.418993 tramp-get-connection-property (7) # check-remote-echo nil
11:16:36.419305 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:36.419621 tramp-get-connection-property (7) # check-remote-echo nil
11:16:36.419927 tramp-get-connection-property (7) # check-remote-echo nil
11:16:36.420250 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:36.420564 tramp-get-connection-property (7) # check-remote-echo nil
11:16:36.420873 tramp-get-connection-property (7) # check-remote-echo nil
11:16:36.421165 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:36.421477 tramp-get-connection-property (7) # check-remote-echo nil
11:16:36.421786 tramp-get-connection-property (7) # check-remote-echo nil
11:16:36.422068 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:36.422397 tramp-get-connection-property (7) # check-remote-echo nil
11:16:36.422699 tramp-get-connection-property (7) # check-remote-echo nil
11:16:36.422980 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:36.423305 tramp-get-connection-property (7) # check-remote-echo nil
11:16:36.423605 tramp-get-connection-property (7) # check-remote-echo nil
11:16:36.423889 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:36.424248 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:37.424865 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:37.425308 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:37.425645 tramp-get-connection-property (7) # check-remote-echo nil
11:16:37.425974 tramp-get-connection-property (7) # check-remote-echo nil
11:16:37.426377 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:37.426700 tramp-get-connection-property (7) # check-remote-echo nil
11:16:37.427008 tramp-get-connection-property (7) # check-remote-echo nil
11:16:37.427344 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:37.427683 tramp-get-connection-property (7) # check-remote-echo nil
11:16:37.427984 tramp-get-connection-property (7) # check-remote-echo nil
11:16:37.428333 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:37.428679 tramp-get-connection-property (7) # check-remote-echo nil
11:16:37.428986 tramp-get-connection-property (7) # check-remote-echo nil
11:16:37.429304 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:37.429618 tramp-get-connection-property (7) # check-remote-echo nil
11:16:37.429929 tramp-get-connection-property (7) # check-remote-echo nil
11:16:37.430381 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:37.430716 tramp-get-connection-property (7) # check-remote-echo nil
11:16:37.431032 tramp-get-connection-property (7) # check-remote-echo nil
11:16:37.431333 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:37.431655 tramp-get-connection-property (7) # check-remote-echo nil
11:16:37.431961 tramp-get-connection-property (7) # check-remote-echo nil
11:16:37.432256 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:37.432571 tramp-get-connection-property (7) # check-remote-echo nil
11:16:37.432877 tramp-get-connection-property (7) # check-remote-echo nil
11:16:37.433175 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:37.433484 tramp-get-connection-property (7) # check-remote-echo nil
11:16:37.433784 tramp-get-connection-property (7) # check-remote-echo nil
11:16:37.434067 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:37.434293 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:38.434924 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:38.435373 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:38.435719 tramp-get-connection-property (7) # check-remote-echo nil
11:16:38.436038 tramp-get-connection-property (7) # check-remote-echo nil
11:16:38.436451 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:38.436791 tramp-get-connection-property (7) # check-remote-echo nil
11:16:38.437108 tramp-get-connection-property (7) # check-remote-echo nil
11:16:38.437459 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:38.437810 tramp-get-connection-property (7) # check-remote-echo nil
11:16:38.438135 tramp-get-connection-property (7) # check-remote-echo nil
11:16:38.438482 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:38.438801 tramp-get-connection-property (7) # check-remote-echo nil
11:16:38.439131 tramp-get-connection-property (7) # check-remote-echo nil
11:16:38.439433 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:38.453459 tramp-get-connection-property (7) # check-remote-echo nil
11:16:38.453573 tramp-get-connection-property (7) # check-remote-echo nil
11:16:38.453657 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:38.453745 tramp-get-connection-property (7) # check-remote-echo nil
11:16:38.453822 tramp-get-connection-property (7) # check-remote-echo nil
11:16:38.453893 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:38.453969 tramp-get-connection-property (7) # check-remote-echo nil
11:16:38.454058 tramp-get-connection-property (7) # check-remote-echo nil
11:16:38.454144 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:38.454221 tramp-get-connection-property (7) # check-remote-echo nil
11:16:38.454296 tramp-get-connection-property (7) # check-remote-echo nil
11:16:38.454364 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:38.454440 tramp-get-connection-property (7) # check-remote-echo nil
11:16:38.454514 tramp-get-connection-property (7) # check-remote-echo nil
11:16:38.454580 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:38.454656 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:39.455296 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:39.455667 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:39.456002 tramp-get-connection-property (7) # check-remote-echo nil
11:16:39.456339 tramp-get-connection-property (7) # check-remote-echo nil
11:16:39.456737 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:39.457056 tramp-get-connection-property (7) # check-remote-echo nil
11:16:39.457381 tramp-get-connection-property (7) # check-remote-echo nil
11:16:39.457710 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:39.458049 tramp-get-connection-property (7) # check-remote-echo nil
11:16:39.458367 tramp-get-connection-property (7) # check-remote-echo nil
11:16:39.458698 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:39.459018 tramp-get-connection-property (7) # check-remote-echo nil
11:16:39.459345 tramp-get-connection-property (7) # check-remote-echo nil
11:16:39.459639 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:39.459957 tramp-get-connection-property (7) # check-remote-echo nil
11:16:39.460280 tramp-get-connection-property (7) # check-remote-echo nil
11:16:39.460586 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:39.460903 tramp-get-connection-property (7) # check-remote-echo nil
11:16:39.461228 tramp-get-connection-property (7) # check-remote-echo nil
11:16:39.461514 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:39.461829 tramp-get-connection-property (7) # check-remote-echo nil
11:16:39.462146 tramp-get-connection-property (7) # check-remote-echo nil
11:16:39.462433 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:39.462748 tramp-get-connection-property (7) # check-remote-echo nil
11:16:39.463051 tramp-get-connection-property (7) # check-remote-echo nil
11:16:39.463346 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:39.463656 tramp-get-connection-property (7) # check-remote-echo nil
11:16:39.463972 tramp-get-connection-property (7) # check-remote-echo nil
11:16:39.464258 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:39.464350 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:40.464922 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:40.465376 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:40.465744 tramp-get-connection-property (7) # check-remote-echo nil
11:16:40.466104 tramp-get-connection-property (7) # check-remote-echo nil
11:16:40.466514 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:40.466833 tramp-get-connection-property (7) # check-remote-echo nil
11:16:40.467166 tramp-get-connection-property (7) # check-remote-echo nil
11:16:40.467491 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:40.467828 tramp-get-connection-property (7) # check-remote-echo nil
11:16:40.468143 tramp-get-connection-property (7) # check-remote-echo nil
11:16:40.468475 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:40.468791 tramp-get-connection-property (7) # check-remote-echo nil
11:16:40.469096 tramp-get-connection-property (7) # check-remote-echo nil
11:16:40.469407 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:40.469723 tramp-get-connection-property (7) # check-remote-echo nil
11:16:40.470027 tramp-get-connection-property (7) # check-remote-echo nil
11:16:40.470350 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:40.470673 tramp-get-connection-property (7) # check-remote-echo nil
11:16:40.470980 tramp-get-connection-property (7) # check-remote-echo nil
11:16:40.471276 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:40.471592 tramp-get-connection-property (7) # check-remote-echo nil
11:16:40.471906 tramp-get-connection-property (7) # check-remote-echo nil
11:16:40.472201 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:40.472516 tramp-get-connection-property (7) # check-remote-echo nil
11:16:40.472822 tramp-get-connection-property (7) # check-remote-echo nil
11:16:40.473097 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:40.473423 tramp-get-connection-property (7) # check-remote-echo nil
11:16:40.473723 tramp-get-connection-property (7) # check-remote-echo nil
11:16:40.474003 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:40.474275 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:41.474871 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:41.475329 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:41.475667 tramp-get-connection-property (7) # check-remote-echo nil
11:16:41.475986 tramp-get-connection-property (7) # check-remote-echo nil
11:16:41.476390 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:41.476712 tramp-get-connection-property (7) # check-remote-echo nil
11:16:41.477018 tramp-get-connection-property (7) # check-remote-echo nil
11:16:41.477353 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:41.477697 tramp-get-connection-property (7) # check-remote-echo nil
11:16:41.477997 tramp-get-connection-property (7) # check-remote-echo nil
11:16:41.478336 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:41.478690 tramp-get-connection-property (7) # check-remote-echo nil
11:16:41.478997 tramp-get-connection-property (7) # check-remote-echo nil
11:16:41.479311 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:41.479626 tramp-get-connection-property (7) # check-remote-echo nil
11:16:41.479926 tramp-get-connection-property (7) # check-remote-echo nil
11:16:41.480250 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:41.480564 tramp-get-connection-property (7) # check-remote-echo nil
11:16:41.480884 tramp-get-connection-property (7) # check-remote-echo nil
11:16:41.481184 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:41.481497 tramp-get-connection-property (7) # check-remote-echo nil
11:16:41.481804 tramp-get-connection-property (7) # check-remote-echo nil
11:16:41.482083 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:41.482413 tramp-get-connection-property (7) # check-remote-echo nil
11:16:41.482716 tramp-get-connection-property (7) # check-remote-echo nil
11:16:41.483021 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:41.483348 tramp-get-connection-property (7) # check-remote-echo nil
11:16:41.483650 tramp-get-connection-property (7) # check-remote-echo nil
11:16:41.483933 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:41.484259 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:42.484856 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:42.485293 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:42.485630 tramp-get-connection-property (7) # check-remote-echo nil
11:16:42.485955 tramp-get-connection-property (7) # check-remote-echo nil
11:16:42.486361 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:42.486682 tramp-get-connection-property (7) # check-remote-echo nil
11:16:42.486987 tramp-get-connection-property (7) # check-remote-echo nil
11:16:42.487323 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:42.487662 tramp-get-connection-property (7) # check-remote-echo nil
11:16:42.487960 tramp-get-connection-property (7) # check-remote-echo nil
11:16:42.488301 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:42.488616 tramp-get-connection-property (7) # check-remote-echo nil
11:16:42.488920 tramp-get-connection-property (7) # check-remote-echo nil
11:16:42.489228 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:42.489541 tramp-get-connection-property (7) # check-remote-echo nil
11:16:42.489849 tramp-get-connection-property (7) # check-remote-echo nil
11:16:42.490166 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:42.490479 tramp-get-connection-property (7) # check-remote-echo nil
11:16:42.490793 tramp-get-connection-property (7) # check-remote-echo nil
11:16:42.491075 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:42.491406 tramp-get-connection-property (7) # check-remote-echo nil
11:16:42.491744 tramp-get-connection-property (7) # check-remote-echo nil
11:16:42.492031 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:42.492364 tramp-get-connection-property (7) # check-remote-echo nil
11:16:42.492668 tramp-get-connection-property (7) # check-remote-echo nil
11:16:42.492951 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:42.493272 tramp-get-connection-property (7) # check-remote-echo nil
11:16:42.493573 tramp-get-connection-property (7) # check-remote-echo nil
11:16:42.493854 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:42.494215 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:43.494816 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:43.495257 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:43.495597 tramp-get-connection-property (7) # check-remote-echo nil
11:16:43.495925 tramp-get-connection-property (7) # check-remote-echo nil
11:16:43.496331 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:43.496656 tramp-get-connection-property (7) # check-remote-echo nil
11:16:43.496968 tramp-get-connection-property (7) # check-remote-echo nil
11:16:43.497303 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:43.497647 tramp-get-connection-property (7) # check-remote-echo nil
11:16:43.497947 tramp-get-connection-property (7) # check-remote-echo nil
11:16:43.498294 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:43.498608 tramp-get-connection-property (7) # check-remote-echo nil
11:16:43.498911 tramp-get-connection-property (7) # check-remote-echo nil
11:16:43.499227 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:43.499544 tramp-get-connection-property (7) # check-remote-echo nil
11:16:43.499853 tramp-get-connection-property (7) # check-remote-echo nil
11:16:43.500171 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:43.500490 tramp-get-connection-property (7) # check-remote-echo nil
11:16:43.500802 tramp-get-connection-property (7) # check-remote-echo nil
11:16:43.501084 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:43.501417 tramp-get-connection-property (7) # check-remote-echo nil
11:16:43.501724 tramp-get-connection-property (7) # check-remote-echo nil
11:16:43.502004 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:43.502333 tramp-get-connection-property (7) # check-remote-echo nil
11:16:43.502640 tramp-get-connection-property (7) # check-remote-echo nil
11:16:43.502921 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:43.503239 tramp-get-connection-property (7) # check-remote-echo nil
11:16:43.503546 tramp-get-connection-property (7) # check-remote-echo nil
11:16:43.503843 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:43.504211 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:44.504856 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:44.505315 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:44.505669 tramp-get-connection-property (7) # check-remote-echo nil
11:16:44.506031 tramp-get-connection-property (7) # check-remote-echo nil
11:16:44.522623 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:44.522747 tramp-get-connection-property (7) # check-remote-echo nil
11:16:44.522832 tramp-get-connection-property (7) # check-remote-echo nil
11:16:44.522913 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:44.522994 tramp-get-connection-property (7) # check-remote-echo nil
11:16:44.523068 tramp-get-connection-property (7) # check-remote-echo nil
11:16:44.523154 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:44.523229 tramp-get-connection-property (7) # check-remote-echo nil
11:16:44.523304 tramp-get-connection-property (7) # check-remote-echo nil
11:16:44.523377 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:44.523454 tramp-get-connection-property (7) # check-remote-echo nil
11:16:44.523528 tramp-get-connection-property (7) # check-remote-echo nil
11:16:44.523601 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:44.523680 tramp-get-connection-property (7) # check-remote-echo nil
11:16:44.523753 tramp-get-connection-property (7) # check-remote-echo nil
11:16:44.523822 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:44.523897 tramp-get-connection-property (7) # check-remote-echo nil
11:16:44.523971 tramp-get-connection-property (7) # check-remote-echo nil
11:16:44.524038 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:44.524127 tramp-get-connection-property (7) # check-remote-echo nil
11:16:44.524203 tramp-get-connection-property (7) # check-remote-echo nil
11:16:44.524271 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:44.524347 tramp-get-connection-property (7) # check-remote-echo nil
11:16:44.524420 tramp-get-connection-property (7) # check-remote-echo nil
11:16:44.524486 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:44.524562 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:45.525253 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:45.525640 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:45.525980 tramp-get-connection-property (7) # check-remote-echo nil
11:16:45.526317 tramp-get-connection-property (7) # check-remote-echo nil
11:16:45.526715 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:45.527036 tramp-get-connection-property (7) # check-remote-echo nil
11:16:45.527363 tramp-get-connection-property (7) # check-remote-echo nil
11:16:45.527690 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:45.528029 tramp-get-connection-property (7) # check-remote-echo nil
11:16:45.528349 tramp-get-connection-property (7) # check-remote-echo nil
11:16:45.528676 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:45.529029 tramp-get-connection-property (7) # check-remote-echo nil
11:16:45.529353 tramp-get-connection-property (7) # check-remote-echo nil
11:16:45.529649 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:45.529963 tramp-get-connection-property (7) # check-remote-echo nil
11:16:45.530286 tramp-get-connection-property (7) # check-remote-echo nil
11:16:45.530598 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:45.530928 tramp-get-connection-property (7) # check-remote-echo nil
11:16:45.531252 tramp-get-connection-property (7) # check-remote-echo nil
11:16:45.531538 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:45.531853 tramp-get-connection-property (7) # check-remote-echo nil
11:16:45.532178 tramp-get-connection-property (7) # check-remote-echo nil
11:16:45.532467 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:45.532782 tramp-get-connection-property (7) # check-remote-echo nil
11:16:45.533090 tramp-get-connection-property (7) # check-remote-echo nil
11:16:45.533386 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:45.533702 tramp-get-connection-property (7) # check-remote-echo nil
11:16:45.534007 tramp-get-connection-property (7) # check-remote-echo nil
11:16:45.534268 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:45.534348 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:46.534996 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:46.535452 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:46.535791 tramp-get-connection-property (7) # check-remote-echo nil
11:16:46.536134 tramp-get-connection-property (7) # check-remote-echo nil
11:16:46.536526 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:46.536848 tramp-get-connection-property (7) # check-remote-echo nil
11:16:46.537176 tramp-get-connection-property (7) # check-remote-echo nil
11:16:46.537505 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:46.537848 tramp-get-connection-property (7) # check-remote-echo nil
11:16:46.538162 tramp-get-connection-property (7) # check-remote-echo nil
11:16:46.538499 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:46.538810 tramp-get-connection-property (7) # check-remote-echo nil
11:16:46.539125 tramp-get-connection-property (7) # check-remote-echo nil
11:16:46.539430 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:46.539744 tramp-get-connection-property (7) # check-remote-echo nil
11:16:46.540052 tramp-get-connection-property (7) # check-remote-echo nil
11:16:46.540374 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:46.540694 tramp-get-connection-property (7) # check-remote-echo nil
11:16:46.541003 tramp-get-connection-property (7) # check-remote-echo nil
11:16:46.541301 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:46.541621 tramp-get-connection-property (7) # check-remote-echo nil
11:16:46.541963 tramp-get-connection-property (7) # check-remote-echo nil
11:16:46.542261 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:46.542580 tramp-get-connection-property (7) # check-remote-echo nil
11:16:46.542886 tramp-get-connection-property (7) # check-remote-echo nil
11:16:46.543184 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:46.543497 tramp-get-connection-property (7) # check-remote-echo nil
11:16:46.543800 tramp-get-connection-property (7) # check-remote-echo nil
11:16:46.544082 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:46.544297 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:47.544923 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:47.545381 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:47.545721 tramp-get-connection-property (7) # check-remote-echo nil
11:16:47.546047 tramp-get-connection-property (7) # check-remote-echo nil
11:16:47.546453 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:47.546780 tramp-get-connection-property (7) # check-remote-echo nil
11:16:47.547088 tramp-get-connection-property (7) # check-remote-echo nil
11:16:47.547422 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:47.547760 tramp-get-connection-property (7) # check-remote-echo nil
11:16:47.548063 tramp-get-connection-property (7) # check-remote-echo nil
11:16:47.548412 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:47.548727 tramp-get-connection-property (7) # check-remote-echo nil
11:16:47.549035 tramp-get-connection-property (7) # check-remote-echo nil
11:16:47.549351 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:47.549667 tramp-get-connection-property (7) # check-remote-echo nil
11:16:47.549978 tramp-get-connection-property (7) # check-remote-echo nil
11:16:47.550307 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:47.550623 tramp-get-connection-property (7) # check-remote-echo nil
11:16:47.550933 tramp-get-connection-property (7) # check-remote-echo nil
11:16:47.551233 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:47.551557 tramp-get-connection-property (7) # check-remote-echo nil
11:16:47.551860 tramp-get-connection-property (7) # check-remote-echo nil
11:16:47.552153 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:47.552473 tramp-get-connection-property (7) # check-remote-echo nil
11:16:47.552777 tramp-get-connection-property (7) # check-remote-echo nil
11:16:47.553061 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:47.553384 tramp-get-connection-property (7) # check-remote-echo nil
11:16:47.553690 tramp-get-connection-property (7) # check-remote-echo nil
11:16:47.553972 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:47.554267 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:48.554866 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:48.555325 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:48.555675 tramp-get-connection-property (7) # check-remote-echo nil
11:16:48.556029 tramp-get-connection-property (7) # check-remote-echo nil
11:16:48.556444 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:48.556773 tramp-get-connection-property (7) # check-remote-echo nil
11:16:48.557083 tramp-get-connection-property (7) # check-remote-echo nil
11:16:48.557430 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:48.557767 tramp-get-connection-property (7) # check-remote-echo nil
11:16:48.558068 tramp-get-connection-property (7) # check-remote-echo nil
11:16:48.558415 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:48.558731 tramp-get-connection-property (7) # check-remote-echo nil
11:16:48.559044 tramp-get-connection-property (7) # check-remote-echo nil
11:16:48.559353 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:48.559668 tramp-get-connection-property (7) # check-remote-echo nil
11:16:48.559982 tramp-get-connection-property (7) # check-remote-echo nil
11:16:48.560301 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:48.560622 tramp-get-connection-property (7) # check-remote-echo nil
11:16:48.560929 tramp-get-connection-property (7) # check-remote-echo nil
11:16:48.561225 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:48.561547 tramp-get-connection-property (7) # check-remote-echo nil
11:16:48.561851 tramp-get-connection-property (7) # check-remote-echo nil
11:16:48.562152 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:48.562465 tramp-get-connection-property (7) # check-remote-echo nil
11:16:48.562767 tramp-get-connection-property (7) # check-remote-echo nil
11:16:48.563050 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:48.563374 tramp-get-connection-property (7) # check-remote-echo nil
11:16:48.563683 tramp-get-connection-property (7) # check-remote-echo nil
11:16:48.563956 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:48.564266 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:49.564861 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:49.565318 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:49.565671 tramp-get-connection-property (7) # check-remote-echo nil
11:16:49.565990 tramp-get-connection-property (7) # check-remote-echo nil
11:16:49.566403 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:49.566726 tramp-get-connection-property (7) # check-remote-echo nil
11:16:49.567037 tramp-get-connection-property (7) # check-remote-echo nil
11:16:49.567379 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:49.567715 tramp-get-connection-property (7) # check-remote-echo nil
11:16:49.568019 tramp-get-connection-property (7) # check-remote-echo nil
11:16:49.568362 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:49.568711 tramp-get-connection-property (7) # check-remote-echo nil
11:16:49.569025 tramp-get-connection-property (7) # check-remote-echo nil
11:16:49.569337 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:49.569672 tramp-get-connection-property (7) # check-remote-echo nil
11:16:49.569989 tramp-get-connection-property (7) # check-remote-echo nil
11:16:49.570324 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:49.570660 tramp-get-connection-property (7) # check-remote-echo nil
11:16:49.570978 tramp-get-connection-property (7) # check-remote-echo nil
11:16:49.571286 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:49.571612 tramp-get-connection-property (7) # check-remote-echo nil
11:16:49.571925 tramp-get-connection-property (7) # check-remote-echo nil
11:16:49.572231 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:49.572550 tramp-get-connection-property (7) # check-remote-echo nil
11:16:49.572869 tramp-get-connection-property (7) # check-remote-echo nil
11:16:49.573168 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:49.573494 tramp-get-connection-property (7) # check-remote-echo nil
11:16:49.585278 tramp-get-connection-property (7) # check-remote-echo nil
11:16:49.585384 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:49.585473 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:50.586076 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:50.586540 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:50.586888 tramp-get-connection-property (7) # check-remote-echo nil
11:16:50.587229 tramp-get-connection-property (7) # check-remote-echo nil
11:16:50.587624 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:50.587948 tramp-get-connection-property (7) # check-remote-echo nil
11:16:50.588274 tramp-get-connection-property (7) # check-remote-echo nil
11:16:50.588596 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:50.588932 tramp-get-connection-property (7) # check-remote-echo nil
11:16:50.589251 tramp-get-connection-property (7) # check-remote-echo nil
11:16:50.589576 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:50.589886 tramp-get-connection-property (7) # check-remote-echo nil
11:16:50.590212 tramp-get-connection-property (7) # check-remote-echo nil
11:16:50.590509 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:50.590824 tramp-get-connection-property (7) # check-remote-echo nil
11:16:50.591142 tramp-get-connection-property (7) # check-remote-echo nil
11:16:50.591457 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:50.591775 tramp-get-connection-property (7) # check-remote-echo nil
11:16:50.592081 tramp-get-connection-property (7) # check-remote-echo nil
11:16:50.592389 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:50.592708 tramp-get-connection-property (7) # check-remote-echo nil
11:16:50.593051 tramp-get-connection-property (7) # check-remote-echo nil
11:16:50.593356 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:50.593676 tramp-get-connection-property (7) # check-remote-echo nil
11:16:50.593980 tramp-get-connection-property (7) # check-remote-echo nil
11:16:50.594262 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:50.594338 tramp-get-connection-property (7) # check-remote-echo nil
11:16:50.594414 tramp-get-connection-property (7) # check-remote-echo nil
11:16:50.594484 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:50.594562 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:51.595223 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:51.595611 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:51.595951 tramp-get-connection-property (7) # check-remote-echo nil
11:16:51.596287 tramp-get-connection-property (7) # check-remote-echo nil
11:16:51.596684 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:51.597005 tramp-get-connection-property (7) # check-remote-echo nil
11:16:51.597330 tramp-get-connection-property (7) # check-remote-echo nil
11:16:51.597657 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:51.597992 tramp-get-connection-property (7) # check-remote-echo nil
11:16:51.598315 tramp-get-connection-property (7) # check-remote-echo nil
11:16:51.598641 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:51.598962 tramp-get-connection-property (7) # check-remote-echo nil
11:16:51.599288 tramp-get-connection-property (7) # check-remote-echo nil
11:16:51.599596 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:51.599912 tramp-get-connection-property (7) # check-remote-echo nil
11:16:51.600234 tramp-get-connection-property (7) # check-remote-echo nil
11:16:51.600545 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:51.600862 tramp-get-connection-property (7) # check-remote-echo nil
11:16:51.601192 tramp-get-connection-property (7) # check-remote-echo nil
11:16:51.601478 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:51.601792 tramp-get-connection-property (7) # check-remote-echo nil
11:16:51.602104 tramp-get-connection-property (7) # check-remote-echo nil
11:16:51.602404 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:51.602721 tramp-get-connection-property (7) # check-remote-echo nil
11:16:51.603024 tramp-get-connection-property (7) # check-remote-echo nil
11:16:51.603321 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:51.603637 tramp-get-connection-property (7) # check-remote-echo nil
11:16:51.603942 tramp-get-connection-property (7) # check-remote-echo nil
11:16:51.604251 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:51.604332 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:52.604936 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:52.605395 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:52.605736 tramp-get-connection-property (7) # check-remote-echo nil
11:16:52.606101 tramp-get-connection-property (7) # check-remote-echo nil
11:16:52.606512 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:52.606839 tramp-get-connection-property (7) # check-remote-echo nil
11:16:52.607162 tramp-get-connection-property (7) # check-remote-echo nil
11:16:52.607486 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:52.607828 tramp-get-connection-property (7) # check-remote-echo nil
11:16:52.608140 tramp-get-connection-property (7) # check-remote-echo nil
11:16:52.608475 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:52.608787 tramp-get-connection-property (7) # check-remote-echo nil
11:16:52.609090 tramp-get-connection-property (7) # check-remote-echo nil
11:16:52.609404 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:52.609719 tramp-get-connection-property (7) # check-remote-echo nil
11:16:52.610031 tramp-get-connection-property (7) # check-remote-echo nil
11:16:52.610353 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:52.610673 tramp-get-connection-property (7) # check-remote-echo nil
11:16:52.610985 tramp-get-connection-property (7) # check-remote-echo nil
11:16:52.611288 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:52.611610 tramp-get-connection-property (7) # check-remote-echo nil
11:16:52.611919 tramp-get-connection-property (7) # check-remote-echo nil
11:16:52.612217 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:52.612534 tramp-get-connection-property (7) # check-remote-echo nil
11:16:52.612840 tramp-get-connection-property (7) # check-remote-echo nil
11:16:52.613133 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:52.613443 tramp-get-connection-property (7) # check-remote-echo nil
11:16:52.613745 tramp-get-connection-property (7) # check-remote-echo nil
11:16:52.614029 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:52.614282 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:53.614832 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:53.615264 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:53.615615 tramp-get-connection-property (7) # check-remote-echo nil
11:16:53.615934 tramp-get-connection-property (7) # check-remote-echo nil
11:16:53.616340 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:53.616671 tramp-get-connection-property (7) # check-remote-echo nil
11:16:53.616980 tramp-get-connection-property (7) # check-remote-echo nil
11:16:53.617322 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:53.617658 tramp-get-connection-property (7) # check-remote-echo nil
11:16:53.617965 tramp-get-connection-property (7) # check-remote-echo nil
11:16:53.618313 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:53.618660 tramp-get-connection-property (7) # check-remote-echo nil
11:16:53.618976 tramp-get-connection-property (7) # check-remote-echo nil
11:16:53.619284 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:53.619598 tramp-get-connection-property (7) # check-remote-echo nil
11:16:53.619908 tramp-get-connection-property (7) # check-remote-echo nil
11:16:53.620228 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:53.620552 tramp-get-connection-property (7) # check-remote-echo nil
11:16:53.620855 tramp-get-connection-property (7) # check-remote-echo nil
11:16:53.621149 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:53.621472 tramp-get-connection-property (7) # check-remote-echo nil
11:16:53.621775 tramp-get-connection-property (7) # check-remote-echo nil
11:16:53.622060 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:53.622390 tramp-get-connection-property (7) # check-remote-echo nil
11:16:53.622693 tramp-get-connection-property (7) # check-remote-echo nil
11:16:53.622978 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:53.623298 tramp-get-connection-property (7) # check-remote-echo nil
11:16:53.623607 tramp-get-connection-property (7) # check-remote-echo nil
11:16:53.623885 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:53.624246 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:54.624875 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:54.625329 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:54.625680 tramp-get-connection-property (7) # check-remote-echo nil
11:16:54.625998 tramp-get-connection-property (7) # check-remote-echo nil
11:16:54.626406 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:54.626730 tramp-get-connection-property (7) # check-remote-echo nil
11:16:54.627035 tramp-get-connection-property (7) # check-remote-echo nil
11:16:54.627376 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:54.627710 tramp-get-connection-property (7) # check-remote-echo nil
11:16:54.628009 tramp-get-connection-property (7) # check-remote-echo nil
11:16:54.628356 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:54.628670 tramp-get-connection-property (7) # check-remote-echo nil
11:16:54.628979 tramp-get-connection-property (7) # check-remote-echo nil
11:16:54.629286 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:54.629599 tramp-get-connection-property (7) # check-remote-echo nil
11:16:54.629909 tramp-get-connection-property (7) # check-remote-echo nil
11:16:54.630226 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:54.630546 tramp-get-connection-property (7) # check-remote-echo nil
11:16:54.630866 tramp-get-connection-property (7) # check-remote-echo nil
11:16:54.631162 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:54.631487 tramp-get-connection-property (7) # check-remote-echo nil
11:16:54.631824 tramp-get-connection-property (7) # check-remote-echo nil
11:16:54.632124 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:54.632439 tramp-get-connection-property (7) # check-remote-echo nil
11:16:54.632740 tramp-get-connection-property (7) # check-remote-echo nil
11:16:54.633025 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:54.633345 tramp-get-connection-property (7) # check-remote-echo nil
11:16:54.633652 tramp-get-connection-property (7) # check-remote-echo nil
11:16:54.633931 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:54.634258 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:55.634872 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:55.635307 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:55.635658 tramp-get-connection-property (7) # check-remote-echo nil
11:16:55.635975 tramp-get-connection-property (7) # check-remote-echo nil
11:16:55.636383 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:55.636701 tramp-get-connection-property (7) # check-remote-echo nil
11:16:55.637009 tramp-get-connection-property (7) # check-remote-echo nil
11:16:55.637358 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:55.637704 tramp-get-connection-property (7) # check-remote-echo nil
11:16:55.638021 tramp-get-connection-property (7) # check-remote-echo nil
11:16:55.638375 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:55.638697 tramp-get-connection-property (7) # check-remote-echo nil
11:16:55.639014 tramp-get-connection-property (7) # check-remote-echo nil
11:16:55.639331 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:55.639682 tramp-get-connection-property (7) # check-remote-echo nil
11:16:55.639995 tramp-get-connection-property (7) # check-remote-echo nil
11:16:55.640328 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:55.640666 tramp-get-connection-property (7) # check-remote-echo nil
11:16:55.640983 tramp-get-connection-property (7) # check-remote-echo nil
11:16:55.653808 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:55.653929 tramp-get-connection-property (7) # check-remote-echo nil
11:16:55.654014 tramp-get-connection-property (7) # check-remote-echo nil
11:16:55.654090 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:55.654185 tramp-get-connection-property (7) # check-remote-echo nil
11:16:55.654261 tramp-get-connection-property (7) # check-remote-echo nil
11:16:55.654330 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:55.654405 tramp-get-connection-property (7) # check-remote-echo nil
11:16:55.654480 tramp-get-connection-property (7) # check-remote-echo nil
11:16:55.654549 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:55.654627 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:56.655306 tramp-accept-process-output (10) # 


[1;31m[root@nixos:/tmp]#[0m 
11:16:56.655694 tramp-process-one-action (5) # Looking for regexp "\(.*ogin\( .*\)?: *\)\'" from remote shell
11:16:56.656033 tramp-get-connection-property (7) # check-remote-echo nil
11:16:56.656409 tramp-get-connection-property (7) # check-remote-echo nil
11:16:56.656806 tramp-process-one-action (5) # Looking for regexp "\(^.*\([pP]assword\|[pP]assphrase\).*:^@? *\)\'" from remote shell
11:16:56.657146 tramp-get-connection-property (7) # check-remote-echo nil
11:16:56.657460 tramp-get-connection-property (7) # check-remote-echo nil
11:16:56.657783 tramp-process-one-action (5) # Looking for regexp "\(^.*\(Connection \(?:\(?:clo\|refu\)sed\)\|Host key verification failed\.\|Login \(?:[Ii]ncorrect\)\|N\(?:ame or service not known\|o supported authentication methods left to try!\)\|Permission denied\|\(?:Sorry, try again\|Timeout, server not responding\)\.\).*\|^.*\(Received signal [0-9]+\).*\)\'" from remote shell
11:16:56.658132 tramp-get-connection-property (7) # check-remote-echo nil
11:16:56.658444 tramp-get-connection-property (7) # check-remote-echo nil
11:16:56.658771 tramp-process-one-action (5) # Looking for regexp "\(^[^#$%>
]*[#$%>] *\)\'" from remote shell
11:16:56.659090 tramp-get-connection-property (7) # check-remote-echo nil
11:16:56.659414 tramp-get-connection-property (7) # check-remote-echo nil
11:16:56.659714 tramp-process-one-action (5) # Looking for regexp "\(\(?:^\|
\)[^]#$%>
]*#?[]#$%>] *\(\[[0-9;]*[a-zA-Z] *\)*\)\'" from remote shell
11:16:56.660032 tramp-get-connection-property (7) # check-remote-echo nil
11:16:56.660351 tramp-get-connection-property (7) # check-remote-echo nil
11:16:56.660662 tramp-process-one-action (5) # Looking for regexp "\(\(Are you sure you want to continue connecting (yes/no)\?\)\s-*\)\'" from remote shell
11:16:56.660979 tramp-get-connection-property (7) # check-remote-echo nil
11:16:56.661300 tramp-get-connection-property (7) # check-remote-echo nil
11:16:56.661588 tramp-process-one-action (5) # Looking for regexp "\(\(\(?:Store key in cache\? (y/\|Update cached key\? (y/n, Return cancels connectio\)n)\)\s-*\)\'" from remote shell
11:16:56.661902 tramp-get-connection-property (7) # check-remote-echo nil
11:16:56.662223 tramp-get-connection-property (7) # check-remote-echo nil
11:16:56.662509 tramp-process-one-action (5) # Looking for regexp "\(\(TERM = (.*)\|Terminal type\? \[.*\]\)\s-*\)\'" from remote shell
11:16:56.662823 tramp-get-connection-property (7) # check-remote-echo nil
11:16:56.663142 tramp-get-connection-property (7) # check-remote-echo nil
11:16:56.663425 tramp-process-one-action (5) # Looking for regexp "\(\)\'" from remote shell
11:16:56.663733 tramp-get-connection-property (7) # check-remote-echo nil
11:16:56.664040 tramp-get-connection-property (7) # check-remote-echo nil
11:16:56.664276 tramp-process-one-action (5) # Call `tramp-action-process-alive'
11:16:56.664364 tramp-accept-process-output (10) # *tramp/sudo root@localhost* run
11:16:57.158915 tramp-accept-process-output (3) # Opening connection for root@localhost using sudo...done
11:16:57.168569 tramp-file-name-handler (1) # Interrupt received in operation (file-name-all-completions  /sudo:root@localhost:/)
11:16:57.168651 tramp-file-name-handler (1) # Interrupt received in operation (file-name-completion  /sudo:root@localhost:/ file-exists-p)
```
