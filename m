From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Mon, 27 Aug 2018 00:01:34 +0000
Message-ID: <39329.c416082775@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-416082775
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re timeout: Looks like this failed because ofborg started both test variants in parallel as one build job because they were given in one command, and they interfered with each other. Seen this before, I think you need to trigger tests separately on ofborg:

@GrahamcOfBorg test initrd-network-ssh.predictable
@GrahamcOfBorg test initrd-network-ssh.unpredictable
