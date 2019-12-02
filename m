From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_5_0: restore __kernel_fpu_{begin,restore}
Date: Mon, 02 Dec 2019 00:13:29 +0000
Message-ID: <61076.c560178839@nixpkgs.nixlore.dev>
In-Reply-To: <61076@nixpkgs.nixlore.dev>
References: <61076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61076#issuecomment-560178839
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, indeed my `perf top` shows me `aes_encrypt_intel` and `aes_aesni_encrypt`, suggesting that AES-NI is working as expected.

I'm still surprised the performance is so bad though, I'm maxed out on 100% CPU for `z_wr_iss` at 100 MB/s.
