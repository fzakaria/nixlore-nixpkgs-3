From: "tailhook" <tailhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrade "shadow" to 4.2.1
Date: Thu, 26 Jun 2014 18:38:20 +0000
Message-ID: <3100.c47262751@nixpkgs.nixlore.dev>
In-Reply-To: <3100@nixpkgs.nixlore.dev>
References: <3100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3100#issuecomment-47262751
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry this doesn't work because newuidmap opens file with `O_NOFOLLOW` so symlink for `/etc/static` doesn't work, should write file directly to `/etc/subuid`. Will fix it shortly.
