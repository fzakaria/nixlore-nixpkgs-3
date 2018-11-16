From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procdump: init at 1.0.1
Date: Fri, 16 Nov 2018 11:55:15 +0000
Message-ID: <50435.c439371529@nixpkgs.nixlore.dev>
In-Reply-To: <50435@nixpkgs.nixlore.dev>
References: <50435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50435#issuecomment-439371529
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> where are those stored?

In the current working dir (now that it really works)

```shell
$ sudo procdump -s 1 -M 1 -p 721

ProcDump v1.0.1 - Sysinternals process dump utility
Copyright (C) 2017 Microsoft Corporation. All rights reserved. Licensed under the MIT license.
Mark Russinovich, Mario Hewardt, John Salem, Javid Habibi
Monitors a process and writes a dump file when the process exceeds the
specified criteria.

Process:                nscd (721)
CPU Threshold:          n/a
Commit Threshold:       >=1
Threshold Seconds:      1
Number of Dumps:        1

Press Ctrl-C to end monitoring without terminating the process.

[12:47:26 - INFO]: Commit: 2 MB
[12:47:28 - INFO]: Core dump 1 generated: nscd_commit_2018-11-16_12:47:26.721

$ ll nscd_commit_2018-11-16_12\:47\:26.721 
-rw-r--r-- 1 root root 453609880 16 nov.  12:47 nscd_commit_2018-11-16_12:47:26.721
```
