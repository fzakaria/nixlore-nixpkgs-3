From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixing attribute name mistake: setguid => setgid
Date: Sat, 17 Jun 2017 02:53:37 +0000
Message-ID: <26657.c309188587@nixpkgs.nixlore.dev>
In-Reply-To: <26657@nixpkgs.nixlore.dev>
References: <26657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26657#issuecomment-309188587
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat okay, I tested the build and I also verified that when `services.postfix.enable = true;` the `sendmail` program's uid is `nobody` and its gid is `postdrop` with the SGID bit set.

(I also tested that the other common setuid and setcap wrappers work correctly, not all, just a sanity check)

Thanks for the quick review.
