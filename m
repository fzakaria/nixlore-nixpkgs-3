From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems: set rust.platform.target-has-atomic as rustc does
Date: Sun, 27 Dec 2026 14:53:07 +0000
Message-ID: <604722.r6521960905@nixpkgs.nixlore.dev>
In-Reply-To: <604722@nixpkgs.nixlore.dev>
References: <604722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604722#pullrequestreview-6521960905
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me. I have a query about whether it's be better to do generation-time parsing or run-time parsing of the list of widths - all things being equal, generation-time would be preferable but that might complicate the script. Don't let that block merging if it's at all annoying.

Also, eventually, we're going to want to bite the bullet and do every target configuration option systematically. But we can easily do a few more rounds of open-coding each one before that starts making sense.

Reviewed-by: sepointon <sepointon@users.noreply.github.com>
