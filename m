From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sssd: init at 1.13.3
Date: Fri, 03 Jun 2016 18:14:45 +0000
Message-ID: <14697.c223653047@nixpkgs.nixlore.dev>
In-Reply-To: <14697@nixpkgs.nixlore.dev>
References: <14697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14697#issuecomment-223653047
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a solution posted at [#554](https://github.com/NixOS/nix/issues/554) here so that it will gain visibility.

I noticed that not all packages require the libnss_sss plugin. Only a few packages do (git, redo, python, etc) that uses getpwuid. So why not create a second package `glibc-with-plugins` with a copy of the `glibc` content and update it with libnss_sss (and any other plugins)? Then the few packages that require libnss_sss plugin can depend on the `glibc-with-plugins` instead of standard `glibc`, and we wont cause the world to be rebuilt. More importantly, whether to depend on `glibc` or `glibc-with-plugins` can be tackled on a package by package basis

Would this be acceptable?
