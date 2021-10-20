From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Wed, 20 Oct 2021 04:22:27 +0000
Message-ID: <85039.c947316641@nixpkgs.nixlore.dev>
In-Reply-To: <85039@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#issuecomment-947316641
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked linux 4.19, 5.10 and 5.14:
 - devlink works on 5.10 and 5.14, the subsystem doesn't exist in 4.x.
 - memory_failure_event doesn't work on any of the three, afaict because CONFIG_MEMORY_FAILURE isn't enabled in the NixOS kernel config. Despite the name, this isn't logging events related to ECC errors, but events related to the kernel trying to survive uncorrectable ECC errors (e.g. by realizing the error is in a harmless buffer cache page it can dump and quarantine).

In both cases, the errors are benign: rasdaemon is correctly reporting that some kernels are missing some features that it _could_ monitor, if you enabled them. But it keeps logging everything else it can.

So, LGTM on my machines. It can see a whole bunch of hardware stuff, maps my DIMM layout correctly, and generally works as well as the running kernel allows it to. I look forward to seeing this merged so I can enable it on my servers :)
