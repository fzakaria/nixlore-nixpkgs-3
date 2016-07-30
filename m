From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mopidy service requires configuration option, prints confusing error message when not present
Date: Sat, 30 Jul 2016 18:19:38 +0000
Message-ID: <17381.c236380897@nixpkgs.nixlore.dev>
In-Reply-To: <17381@nixpkgs.nixlore.dev>
References: <17381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17381#issuecomment-236380897
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siddharthist: Not like a build flag or anything like that. What you do is base your changes on the nixpkgs of your current system. That will minimize building.

```
$ nixos-version 
16.09.git.c7860ca (Flounder)
$ cd nixpkgs
$ git checkout -b my-feature c7860ca
[... edit, test, commit, push to github...]
```

EDIT: "git co" -> "git checkout"
