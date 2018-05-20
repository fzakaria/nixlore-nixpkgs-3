From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Sun, 20 May 2018 08:28:01 +0000
Message-ID: <40399.c390465862@nixpkgs.nixlore.dev>
In-Reply-To: <40399@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#issuecomment-390465862
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK thanks @Mic92 I have fixed those issues. Also I noticed that the [delightful v5 dd-agent code](https://github.com/DataDog/dd-agent/blob/5.11.x/utils/pidfile.py#L17) apart from putting PID files in `/tmp`, also drops Python pickle files, which is reason enough to enable the systemd `PrivateTmp` option.

In no hurry to merge this until it gets some testing from datadog users.
