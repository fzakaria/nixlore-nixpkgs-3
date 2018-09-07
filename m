From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install NixOs from another OS: Failed to move "/boot/loader/loader.conf" into place: Operation not permitted
Date: Fri, 07 Sep 2018 16:29:57 +0000
Message-ID: <46098.c419494376@nixpkgs.nixlore.dev>
In-Reply-To: <46098@nixpkgs.nixlore.dev>
References: <46098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46098#issuecomment-419494376
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing this has to do with the 4.4 kernel not supporting `RENAME_NOREPLACE` which was only introduced in v4.9. Getting a strace of the failing command `/nix/store/3hmpbbcv1db42m9g34c9g4q6qinw50x4-systemd-237/bin/bootctl --path=/boot 'install` would help in confirming that. Or reproducing with a new Ubuntu.
