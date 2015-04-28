From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Curl fails with "curl: (7) Failed to connect to ... port 80: Connection refused"
Date: Tue, 28 Apr 2015 10:49:58 +0000
Message-ID: <7586.c97014204@nixpkgs.nixlore.dev>
In-Reply-To: <7586@nixpkgs.nixlore.dev>
References: <7586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7586#issuecomment-97014204
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news, I found the problem of this issue after reading some tcpdumps. There seems to be some Round-Robin mechanism that switches between IPv4 and IPv6 adresses. www.linuxfromscratch.org has DNS entries for both protocols but only listen on port 80 for IPv4.

Sorry. I think commit e1c65dd can be reverted.

You guys have a voucher for a free beer. @pSub @wwat
