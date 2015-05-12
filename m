From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update cups to 2.0.2
Date: Tue, 12 May 2015 18:29:06 +0000
Message-ID: <7654.c101376529@nixpkgs.nixlore.dev>
In-Reply-To: <7654@nixpkgs.nixlore.dev>
References: <7654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7654#issuecomment-101376529
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what happens is it tries to print `cups.png` ensures that the file is spooled, invokes `lpq -a` which succeeds and then it should call `lprm` to remove the job but I can’t tell from the log what actually happens. Anyway, the subtest fails and it proceeds to the next one: prints `pcre.txt`, runs `lpq` and then fails at the `waitForFile` step.

Is there a way to find out what _actually_ failed? The log is not very helpful :disappointed:.
