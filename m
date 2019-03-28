From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: add service
Date: Thu, 28 Mar 2019 17:10:17 +0000
Message-ID: <56719.c477687998@nixpkgs.nixlore.dev>
In-Reply-To: <56719@nixpkgs.nixlore.dev>
References: <56719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56719#issuecomment-477687998
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added the VM test.

However it currently fail from what I think is a bug in systemd; for the test to be working you need to comment out [`DynamicUser = true;`](https://github.com/NixOS/nixpkgs/pull/56719/files#diff-dd112d231e5ab3c1e612933f08f33589R79).

Let's follow the manual crumbs:
> If DynamicUser= is enabled, RemoveIPC=, PrivateTmp= are implied.
---systemd.exec(5)

So with `DynamicUser=` enabled we also have `PrivateTmp=`.

> If the executable path is prefixed with "+" then the process is executed with 
full privileges. In this mode privilege restrictions configured with User=,
Group=, CapabilityBoundingSet= or the various file system namespacing options
(such as PrivateDevices=, PrivateTmp=) are not applied to the invoked command
line (but still affect any other ExecStart=, ExecStop=, … lines).
---systemd.service(5)

But since we prefixed the path for [`ExecStartPre=`](https://github.com/NixOS/nixpkgs/pull/56719/files#diff-dd112d231e5ab3c1e612933f08f33589R78) the pre-start script should not be affected by `PrivateTmp=`, unfortunately it looks like it's not the case. [Here](https://github.com/NixOS/nixpkgs/files/3019289/miniflux-test.log) is the log of the failing test and [here](https://github.com/NixOS/nixpkgs/files/3019328/miniflux-test2.log) the log of the not failing one (without `DynamicUser=`).

Do you think it is a systemd bug? Could this PR be merged by using a specific user/group?
