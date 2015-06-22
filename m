From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot connect with updated wpa_supplicant
Date: Mon, 22 Jun 2015 14:47:44 +0000
Message-ID: <8332.c114138211@nixpkgs.nixlore.dev>
In-Reply-To: <8332@nixpkgs.nixlore.dev>
References: <8332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8332#issuecomment-114138211
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems one of the painful cases where the real problem is [not in wpa_supplicant](http://lists.shmoo.com/pipermail/hostap/2015-May/032748.html), but for now it's easiest to work around from that side.

Personally I'd disable TLS 1.2 by default. If I read it correctly, that's exactly the trigger in 2.4 update, and we'll have less maintenance work than when staying on an older version altogether.

Any idea about the possible switches? If we set `CONFIG_TLSV12=n`, I suppose it won't be possible to use it at all, even if forced by config, right? Maybe it's not so bad, considering the recent introduction...
