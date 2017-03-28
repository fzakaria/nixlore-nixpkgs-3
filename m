From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LUKS single-password unlock
Date: Tue, 28 Mar 2017 23:52:27 +0000
Message-ID: <24386.c289939950@nixpkgs.nixlore.dev>
In-Reply-To: <24386@nixpkgs.nixlore.dev>
References: <24386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24386#issuecomment-289939950
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I have grub prompt me for a password and then unlock my filesystems afterwards - just thought you might like an insight on a different approach to largely achieve the same thing. I don't think it's documented anywhere that nixos is supposed to respect the order of your entries, and it's not evaluated sequentially like a bash script. The standard approach across most Linux distros is that `crypttab` is used to unlock dependant/second-stage encrypted drives.
