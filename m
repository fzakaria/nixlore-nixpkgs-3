From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Sat, 24 Jun 2017 19:32:50 +0000
Message-ID: <24844.c310861134@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-310861134
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ben0x539 ah, you're right and since most libraries' set `soname` to something short that does mean the simple ld-wrapper approach wouldn't do the trick.

That said, it /does/ appear that if you set `soname` to the absolute path then when using '-lfoo' the absolute path is added to NEEDED which I think is what we want anyway.

Is it possible to patch libraries' soname's after-the-fact without too much trouble?

EDIT: looks like patchelf has a "--set-soname" option? :grin:
