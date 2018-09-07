From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Fri, 07 Sep 2018 05:40:02 +0000
Message-ID: <42838.c419328767@nixpkgs.nixlore.dev>
In-Reply-To: <42838@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#issuecomment-419328767
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1/ I wanted to add tests for the strategies described in https://github.com/NixOS/nixpkgs/pull/42838#issuecomment-411999672 . Confirming these are the default strategies we want would help.
2/ I want to compose kernel configs (kvmConfig + ebpfConfig + mptcpConfig etc). This is already possible via passing extraStructuredConfig=[ kvmConfig ebpfConfig mptcpConfig ] but I would prefer  extraStructuredConfig=mkMerge[ kvmConfig  ebpfConfig mptcpConfig] but I haven't had the time to test it yet.
3/ I wanted to revert the conversion of mptcp and hardened configs to slim the PR a bit.
