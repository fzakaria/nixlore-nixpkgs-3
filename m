From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 13 Feb 2018 03:27:48 +0000
Message-ID: <34645.c365139965@nixpkgs.nixlore.dev>
In-Reply-To: <34645@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#issuecomment-365139965
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Systemd 237 w/musl: WIP, may fix in followup instead

Bah systemd 237 is a pain, currently sorting what to do about its new use of glibc-only FTW_ACTIONRETVAL (and FTW_STOP): https://github.com/systemd/systemd/commit/ed457f1380d690e26163fd3ad6aff946048e1064#diff-3560f8a726af91387da20cfc878fea11 .  We'll see... 

Another gem, this time locally declaring functions specific to glibc internal implementation (not even exported by glbc's headers, not safe to rely on even with glibc):
https://github.com/systemd/systemd/commit/5c30a6d2b805ae9b5dd0ad003b9ee86b8965bc47#diff-4455c5d492b8b6c422f8c86c2929f861R942 .  Maybe we can just call pthread_atfork on musl ?

Looks like might need to punt on systemd for this PR and revisit later :(.
