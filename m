From: "FraioVeio" <FraioVeio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-desktop: init at 19.39161.1
Date: Wed, 18 Nov 2026 14:12:33 +0000
Message-ID: <587988.r5958298602@nixpkgs.nixlore.dev>
In-Reply-To: <587988@nixpkgs.nixlore.dev>
References: <587988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587988#pullrequestreview-5958298602
X-GitHub-Login: FraioVeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118141233.jyoAuH2Y_4kvLythOsCh1ouz9nRlgUMjRO5PWY8veUk@z>

Tested with `nixpkgs-review pr 587988` on x86_64-linux, i3 on X11.

- Builds fine and the app launches
- Login and chat works

+1 to defaulting `withCowork` to `false` as suggested by @recutita: since Cowork falls back to a cloud session anyway, it saves ~0.7 GiB of closure (qemu, OVMF, virtiofsd) for everyone who doesn't need the local VM. It could be mentioned in `longDescription` that `claude-desktop.override { withCowork = true; }` enables it.

Thanks for working on this!
