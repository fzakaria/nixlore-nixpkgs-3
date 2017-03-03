From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My DNS setup no longer works.
Date: Fri, 03 Mar 2017 15:06:11 +0000
Message-ID: <23431.c283977637@nixpkgs.nixlore.dev>
In-Reply-To: <23431@nixpkgs.nixlore.dev>
References: <23431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23431#issuecomment-283977637
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you provide sanitized logging output for the `update-dnscrypt-resolvers` unit? It's not supposed to run at startup, but rather a few minutes after boot. `dnscrypt-proxy` should work without it, however. Can you inspect the contents of `/var/lib/dnscrypt-proxy`? Look for truncated or corrupted files.
