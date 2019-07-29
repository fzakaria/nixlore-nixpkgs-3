From: "bjpbakker" <bjpbakker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: allow wrapping .desktop applications
Date: Mon, 29 Jul 2019 19:43:13 +0000
Message-ID: <65525.c516134559@nixpkgs.nixlore.dev>
In-Reply-To: <65525@nixpkgs.nixlore.dev>
References: <65525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65525#issuecomment-516134559
X-GitHub-Login: bjpbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I tested some more and found that this doesn't cover all situations. First of all the desktop file icons are unavailable in this PR. The tougher issue is that some desktop files are using the fully qualified path in their `Exec` attribute, others use only the executable. The latter will cause a jail in a jail, which breaks some situations as well.

I need to some to rework a proper solution for this. I will create a new PR when I have something better. Until then, I'll close this one.
