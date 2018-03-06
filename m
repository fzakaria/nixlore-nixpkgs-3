From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.6 -> 5.2.8
Date: Tue, 06 Mar 2018 01:47:35 +0000
Message-ID: <36127.c370632150@nixpkgs.nixlore.dev>
In-Reply-To: <36127@nixpkgs.nixlore.dev>
References: <36127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36127#issuecomment-370632150
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill: Well, for the latter, the fix is already in master (88530e02b6fa9b5429dc09972b599e7b0a3af569), the first however is caused by torvalds/linux@72f5e08dbba2d01aa90b592cf76c378ea233b00b, which has landed in kernel 4.14.8. VirtualBox tries to figure out the TSS, but seems to be unable to find the correct location. I'm currently trying to dig through the VirtualBox code to fix it.
