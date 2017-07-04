From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jd-gui fails (no error message)
Date: Tue, 04 Jul 2017 18:00:52 +0000
Message-ID: <27113.c312927238@nixpkgs.nixlore.dev>
In-Reply-To: <27113@nixpkgs.nixlore.dev>
References: <27113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27113#issuecomment-312927238
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strace shows this is because it's a 32bit binary, fails trying to access `/lib/ld-linux.so.2`.

Further investigation shows the binary is upx-packaged, I'll see if I can't put together a fix for this shortly.
