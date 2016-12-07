From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There needs to be an automated tool to harvest the NVD vulnerability database and match it with the current nixpkgs tree.
Date: Wed, 07 Dec 2016 23:58:16 +0000
Message-ID: <20176.c265612238@nixpkgs.nixlore.dev>
In-Reply-To: <20176@nixpkgs.nixlore.dev>
References: <20176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20176#issuecomment-265612238
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this issue was opened before `security` was open source, so that alone may make it closable. It is worth noting that `security` doesn't automatically match to the tree. This is a conscious decision as I believe this automating this process to be far more error prone than the manual method.

Hopefully the founding of the NixOS Security Team (http://lists.science.uu.nl/pipermail/nix-dev/2016-December/022276.html) will make this more reliable (by reducing my bus factor.)

With regards to the NIST guidelines, here is how I'd grade the tooling I've built:

> Use secure, automated workflows to publish, consume, analyze, and act upon cyber threat information.

Use:
 - [x] Secure: we use an open and auditable process preventing fraud, and use HTTPS to fetch updates.
 - [x] Automated: The reports are compiled automatically from the datasource, promising thorough coverage.

To:
 - [ ] Publish: I think this is half-done. The `ported.sh` script makes an effort, but requires manual verification and editing. I think manual verification is good and important, and I'm not looking to eliminate that, but the "half done" part is the tool isn't great :)
 - [x] Consume: Again, the consumption and report generation is fully automated and thorough.
 - [x] Analyze: The current tooling outputs URLs and information, and has some smarts to collate and split packages to increase the likelihood they will be matched to something in nixpkgs. Analysis in inherently a human-driven task.
 - [x] Act Upon: Our weekly lists are promptly and thoroughly closed, with only a few of them ever having carry-over items.

These tools I've built are not perfect, nor the end goal of these developments. However: I do believe they fairly thoroughly cover these requirements.
