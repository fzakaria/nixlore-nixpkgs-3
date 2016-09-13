From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: db is broken on darwin on staging
Date: Tue, 13 Sep 2016 05:04:31 +0000
Message-ID: <18549.c246574933@nixpkgs.nixlore.dev>
In-Reply-To: <18549@nixpkgs.nixlore.dev>
References: <18549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18549#issuecomment-246574933
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clang has only ever used libc++ (not libstdc++) in nixpkgs for as long as I remember, and I don't think it "likes" having inconsistent library versions. Might be worth a try, but I'd mostly want to understand why we were fine with clang 3.7 and things broke when we moved to 3.8, since the Oracle thread suggests that he was seeing the issue on 3.7 when we never did.
