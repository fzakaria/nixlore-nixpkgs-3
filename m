From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot connect with updated wpa_supplicant
Date: Mon, 28 Sep 2015 16:18:08 +0000
Message-ID: <8332.c143794116@nixpkgs.nixlore.dev>
In-Reply-To: <8332@nixpkgs.nixlore.dev>
References: <8332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8332#issuecomment-143794116
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, in this log I see no certificate errors, but there's that `wlp3s0: RSN: PMKID mismatch - authentication server may have derived different MSK?!` which does seem to be the TLS-1.2 bug.

It's possible that commenting-out the config line in 783af9a isn't enough and `=n` has to be used instead. I can't see the default value for sure.
