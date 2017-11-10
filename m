From: "ravloony" <ravloony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] staytus, staytus-module: init at 2017-11-08
Date: Fri, 10 Nov 2017 11:51:35 +0000
Message-ID: <31475.c343454006@nixpkgs.nixlore.dev>
In-Reply-To: <31475@nixpkgs.nixlore.dev>
References: <31475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31475#issuecomment-343454006
X-GitHub-Login: ravloony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the systemd unit file that is generated looks ok. But when it runs, it says:

> staytus-procodile-start[10962]: No processes to start.

procodile is supposed to start two jobs: web, and worker

Running the worker: /nix/store/vs983zxrjb8xwfdx4z2s6lrq6n18ll9c-staytus-rake/bin/staytus-jobs
works,

but running the web job: /nix/store/vs983zxrjb8xwfdx4z2s6lrq6n18ll9c-staytus-rake/bin/staytus-puma
Puma starting in single mode...

> * Version 3.9.1 (ruby 2.3.5-p376), codename: Private Caller
> * Min threads: 5, max threads: 5
> * Environment: production
> ERROR: No application configured, nothing to run


Still trying to figure this out, but not getting very far.
