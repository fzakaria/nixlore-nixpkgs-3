From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_0_2: mark as insecure; fixes #77503 (kinda)
Date: Fri, 21 Feb 2020 23:25:09 +0000
Message-ID: <80746.c589879029@nixpkgs.nixlore.dev>
In-Reply-To: <80746@nixpkgs.nixlore.dev>
References: <80746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80746#issuecomment-589879029
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be fine merging this into master, but disagree with backporting it to 20.03 - that should have been done before the branchoff IMHO.

I'd propose keeping `openssl_1_0_2` in 20.03 as-is (and mark it as insecure if/when there's an advisory without a fix)

We probably could be backporting commits moving packages to a more recent openssl (to prepare for the fallout if it gets insecure), but with all the ZHF effort ongoing for 20.03, I don't really feel like we should fail another 161 packages on `x86_64-linux`.
