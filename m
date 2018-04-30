From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub inconsistent hash
Date: Mon, 30 Apr 2018 19:29:45 +0000
Message-ID: <39308.c385503675@nixpkgs.nixlore.dev>
In-Reply-To: <39308@nixpkgs.nixlore.dev>
References: <39308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39308#issuecomment-385503675
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I was thinking of doing something like this for every fetchzip (which is what fetchFromGitHub uses):

```
find . -type f | tr '[:upper:]' '[:lower:]' | sort | uniq -d | xargs rm -f
```

Basically just get rid of any files that are case conflicts (realizing now that the above won't actually work, but something like it could). It's probably not worth doing because of how rare case conflicts actually are.
