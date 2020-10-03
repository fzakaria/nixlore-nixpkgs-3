From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Sat, 03 Oct 2020 16:53:58 +0000
Message-ID: <75800.c703132361@nixpkgs.nixlore.dev>
In-Reply-To: <75800@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#issuecomment-703132361
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After giving this a lot of thought, I decided to close this now. In fact, I started an attempt to implement the new suggestions this week and spent a lot of time & energy with my colleague @lheckemann last night to patch the C code of `iwd` for this PR.

First of all, let me explain why I'm stopping this effort now: unfortunately `iwd` assumes that it's the only process which is doing *anything* in `/var/lib/iwd` and patching the code to make sure that `iwd` doesn't touch networks defined by NixOS is fairly hard (e.g. removing known networks isn't supported here atm). Also, `iwd` has some fairly weird behavior when establishing a connection (it wasn't reproducible when our code-path was executed and when it wasn't - we spent pretty much time in `gdb` on that).

Apart from that I'm losing the interest in this change as I'm currently re-evaluating `wpa_supplicant` for my personal setup as `iwd` repeatedly has trouble to log into wpa2-enterprise networks (such as the wifi in my office).

However, if someone wants to continue working on this, that's perfectly fine. The current diff on my `nixpkgs` checkout can be found in https://gist.github.com/Ma27/fc3e2bfcdd0aba7e65552a97189d7715 and Linus added some more improvements today in https://git.sr.ht/~linuxhackerman/iwd/log.

Last but not least, @Infinisil & @bqv thanks for the review. I'll check if your ideas are somehow applicable for `networking.wireless.networks` and would file a new PR for that if I get a result that can be included into upstream nixpkgs :)
