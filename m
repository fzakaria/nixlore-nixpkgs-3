From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[wip]_wafHook:_don=E2=80=99t_depend_directly_on?= =?utf-8?q?_python?=
Date: Sat, 29 Aug 2020 17:05:35 +0000
Message-ID: <69310.c683316667@nixpkgs.nixlore.dev>
In-Reply-To: <69310@nixpkgs.nixlore.dev>
References: <69310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69310#issuecomment-683316667
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If that's indeed the case in Nixpkgs the default wafHook could be provided without waf. This would then reduce the impact of future wafpackage updates.

I'm not sure I understand what is being proposed here. Do I understand correctly, that this will result in the following two options:
1. ```nativeBuildInputs = [ wafHook waf ];``` for when we use waf from nixpkgs
2.
```
nativeBuildInputs = [ wafHook python ];
wafPath = "./waf";
```

?

And then a more explicitly coupled way could look like:
1. ```nativeBuildInputs = [ wafHook ];```
2. ```nativeBuildInputs = [ (wafHook.override { waf = "./waf"; }) ];```
