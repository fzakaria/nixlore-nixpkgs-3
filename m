From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add FPGA tools nMigen and Glasgow
Date: Sun, 01 Sep 2019 17:02:27 +0000
Message-ID: <67827.r282352881@nixpkgs.nixlore.dev>
In-Reply-To: <67827@nixpkgs.nixlore.dev>
References: <67827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67827#pullrequestreview-282352881
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All the changes here look great as usual @emilazy, thank you! (though I haven't tested them all myself).

Would you mind doing one thing: could we just flatten commit e9e73ab6ed321c33e3932b1f9c37519b86fde4b5 (`"nextpnr: fix build on clang/macOS"`) directly into ef19eba10e0b79e764dad6ea5a856d0114345058 (`"nextpnr: 2019.08.21 -> 2019.08.31"`) so that the update and fix are all-in-one? (I realize not everyone likes rebasing like this, but generally I prefer to avoid incurring commits for things that only strictly fix build breaks introduced by something else -- it makes `git bisect` for example more annoying to use.)

But the actual changes themselves look fine. So let's go ahead and try to start getting borg to cycle things.

Reviewed-by: thoughtpolice <thoughtpolice@users.noreply.github.com>
