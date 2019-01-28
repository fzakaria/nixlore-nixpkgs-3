From: "klntsky" <klntsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] create_ap: init at 0.4.6
Date: Mon, 28 Jan 2019 19:22:40 +0000
Message-ID: <54000.c458265828@nixpkgs.nixlore.dev>
In-Reply-To: <54000@nixpkgs.nixlore.dev>
References: <54000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54000#issuecomment-458265828
X-GitHub-Login: klntsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without CAP_DAC_OVERRIDE it can't set unmanaged status to devices owned by NetworkManager, because of `read-only file system`.

If the device is already unmanaged, then everything's OK - that's why I caught this problem that late.

Strangely enough, `ReadWritePaths = "-/etc/NetworkManager/"` line that was added earlier didn't help (I was thinking that it did).
