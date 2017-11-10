From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Fri, 10 Nov 2017 23:59:01 +0000
Message-ID: <31094.c343618163@nixpkgs.nixlore.dev>
In-Reply-To: <31094@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#issuecomment-343618163
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got `dev` paths count to zero by explicitly specifying output of `glib` that we want to propagate:

```diff
- propagatedBuildInputs = [ glib ];
+ propagatedBuildInputs = [ glib.out ];
```
