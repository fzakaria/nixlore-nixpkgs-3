From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonApplication: use new function for Python applications
Date: Fri, 19 Feb 2016 12:23:01 +0000
Message-ID: <13124.c186196536@nixpkgs.nixlore.dev>
In-Reply-To: <13124@nixpkgs.nixlore.dev>
References: <13124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13124#issuecomment-186196536
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe something like (untested):

```
for f in $(git diff --name-only); do
    sed -e '/namePrefix *=/d' -i $f
done
```
