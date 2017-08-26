From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The Broadcom 4331 firmware does not always load
Date: Sat, 26 Aug 2017 11:19:10 +0000
Message-ID: <28567.c325116603@nixpkgs.nixlore.dev>
In-Reply-To: <28567@nixpkgs.nixlore.dev>
References: <28567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28567#issuecomment-325116603
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those messages imply that the kernel's built-in `b43` driver got loaded before your proprietary `wl` driver. So you need to blacklist that (what exactly needs blacklisting is documented somewhere online IIRC) or maybe there's even the possibility getting the open source builtin driver to work once given the right firmware files.
