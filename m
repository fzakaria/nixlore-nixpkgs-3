From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Several packages have sbin folders
Date: Sat, 26 Dec 2015 08:22:59 +0000
Message-ID: <11939.c167294601@nixpkgs.nixlore.dev>
In-Reply-To: <11939@nixpkgs.nixlore.dev>
References: <11939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11939#issuecomment-167294601
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A stricter policy would be to remove /sbin completely;

That would first need quite some changes in nixpkgs:

```
$ git grep '}/sbin' | wc -l
315
```

but it should be safe to sed this without much checking.
