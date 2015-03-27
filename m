From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix `bind` broken build
Date: Fri, 27 Mar 2015 11:03:15 +0000
Message-ID: <7000.c86901134@nixpkgs.nixlore.dev>
In-Reply-To: <7000@nixpkgs.nixlore.dev>
References: <7000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7000#issuecomment-86901134
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to reproduce that problem (tried on master 883ee4dd72). It's saying

```
checking for json library... no
```

I would expect the problem is that your builds aren't chrooted, so the script picks up some stuff from `/usr/*`. Well, maybe we should have the json support anyway?
