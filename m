From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "systemctl list-unit-files" doesn't work
Date: Mon, 31 Aug 2015 08:18:54 +0000
Message-ID: <1083.c136297769@nixpkgs.nixlore.dev>
In-Reply-To: <1083@nixpkgs.nixlore.dev>
References: <1083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1083#issuecomment-136297769
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can patch systemd for reading, should be safe. Lennart talks about enable/disable which creates/removes symlinks and may be unsafe in case of suspicious symlinks. But for listing, I think we're safe to patch it and even propose upstream.
