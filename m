From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] projectlibre: init at 1.6.2
Date: Thu, 30 Mar 2017 12:39:16 +0000
Message-ID: <24466.c290398021@nixpkgs.nixlore.dev>
In-Reply-To: <24466@nixpkgs.nixlore.dev>
References: <24466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24466#issuecomment-290398021
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis fails with
> building path(s) ‘/nix/store/8rm3nlh7zniz8vb5p6ajqhgwsg81lzzk-code’
exporting https://git.code.sf.net/p/projectlibre/code (rev v1.6.2) into /nix/store/8rm3nlh7zniz8vb5p6ajqhgwsg81lzzk-code
Bad commit hash or bad reference.

I believe it's because `v` is prepended to the revision passed to `fetchgit`.
