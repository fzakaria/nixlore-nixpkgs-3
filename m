From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: initrd/luks: allow to reuse passphrases, cleanup
Date: Fri, 10 Aug 2018 23:43:28 +0000
Message-ID: <29441.c412232936@nixpkgs.nixlore.dev>
In-Reply-To: <29441@nixpkgs.nixlore.dev>
References: <29441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29441#issuecomment-412232936
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig

Yeah, I mentioned that above https://github.com/NixOS/nixpkgs/pull/29441#issuecomment-369948058. However, AFAIK, with Linux that memory will be zeroed out anyway before being reused by any process after `ash` `exec`s into the next stage. Also note that even with `cryptsetup` zeroing its memory that passphrase stays for a while copied around kernel ring buffers from traveling from the keyboard to the /dev/console. So, in practice, I feel like there's no actual difference. Enabling memory poisoning by default is a good idea anyway, however.

I can also just patch ash's variable assignment (`set_local_var` in `busybox/shell/hush.c`) if you still think that this zeroing out has to be immediate. This would also be useful for other related code here.
