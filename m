From: "volhovm" <volhovm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gettextWithExpat isn't compatible with git
Date: Tue, 16 Feb 2016 20:00:21 +0000
Message-ID: <13047.c184855043@nixpkgs.nixlore.dev>
In-Reply-To: <13047@nixpkgs.nixlore.dev>
References: <13047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13047#issuecomment-184855043
X-GitHub-Login: volhovm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/git/git/blob/master/git-rebase.sh
Critical point is this:

```
die "$(eval_gettext "invalid upstream \$upstream_name")"
```

I'm not able to check if eval_gettext function is working on my system now + I don't quite understand where `die` is defined itself.
