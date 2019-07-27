From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UIDs are not assigned for all service module users
Date: Sat, 27 Jul 2019 20:38:19 +0000
Message-ID: <60732.c515711962@nixpkgs.nixlore.dev>
In-Reply-To: <60732@nixpkgs.nixlore.dev>
References: <60732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60732#issuecomment-515711962
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil I'd actually personally prefer if we could use  systemd's `DynamicUser` feature for this kind of stuff. It does The Right Thing concerning keeping track of the right owner And means we don't need to allocate uids ourselves at all.

(See http://0pointer.net/blog/dynamic-users-with-systemd.html for more info)
