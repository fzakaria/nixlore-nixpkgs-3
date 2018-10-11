From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: why does /var/log/messages exist when running NixOS tests?
Date: Thu, 11 Oct 2018 23:03:13 +0000
Message-ID: <47522.c429150215@nixpkgs.nixlore.dev>
In-Reply-To: <47522@nixpkgs.nixlore.dev>
References: <47522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47522#issuecomment-429150215
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/var/log/messages` does not generally exist in NixOS test VMs as far as I can see from running other tests.

Note that if you use the driver manually, the state of the machines will be kept in `/tmp/vm-state-<name>`. This might just be left there from your earlier invocations of the VM driver when rsyslogd/syslog-nd created this file.
