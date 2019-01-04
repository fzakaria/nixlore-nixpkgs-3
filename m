From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gping: init at 1.1
Date: Fri, 04 Jan 2019 05:02:08 +0000
Message-ID: <52864.c451354062@nixpkgs.nixlore.dev>
In-Reply-To: <52864@nixpkgs.nixlore.dev>
References: <52864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52864#issuecomment-451354062
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo - Okay, fixed the blank line. I also updated to use Python 3, since it uses `subprocess.getoutput` in one place, which is only available in Python 3. And finally, I patched the path to the `ping` binary. This means it won't pick up the `setuid` wrapper under `/run/wrappers/bin`, but I like this approach better (and one can always add a wrapper for the `gping` binary).
