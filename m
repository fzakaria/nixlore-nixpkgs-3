From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sw-raid: make mdmon start from initrd
Date: Fri, 26 Feb 2016 13:27:18 +0000
Message-ID: <13447.c189271829@nixpkgs.nixlore.dev>
In-Reply-To: <13447@nixpkgs.nixlore.dev>
References: <13447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13447#issuecomment-189271829
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly, it works as follows:
1. In initrd, udev rule fires that starts first `mdmon` (from `init.scope`).
2. Then, when systemd takes over after initrd, it starts `mdmon@` which starts `mdmon --takeover`. It should kill the old `mdmon` but it doesn't do that. I suspect that's because `mdmon` has its full path in its `argv` rather than just `@dmon` -- we probably can fix that in udev rule.

I don't know how that `Before` rule worked, maybe it is expected to work both in initrd (if OS supports it) and in the real system.
