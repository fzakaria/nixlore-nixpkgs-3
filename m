From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazarus: fix linking by the IDE;
Date: Mon, 25 May 2020 01:40:58 +0000
Message-ID: <88839.c633336777@nixpkgs.nixlore.dev>
In-Reply-To: <88839@nixpkgs.nixlore.dev>
References: <88839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88839#issuecomment-633336777
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!
The replacement of all rpaths seems a bit shotgun, but I'm not sure how it's *supposed* to work, so at the least it will fix the immediately apparent issue.

More specifically, would it not be better to only filter the nonexistent `/lib` and `/lib64` (I think it was?) of the `startlazarus` derivation? - at least, on a the specific level, that's what it was complaining about.

I don't know if other `rpaths` will ever be necessary?
Or in that case should one just pass `NIX_LDFLAGS` in the external environment, as per the usual extension mechanism of makeWrapper? (it makes a provision for appending to the env var it sets, if I read the source correctly.)
