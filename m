From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using nix-env -qa on systems without 'less' command returns error
Date: Mon, 15 May 2017 12:37:09 +0000
Message-ID: <25799.c301461993@nixpkgs.nixlore.dev>
In-Reply-To: <25799@nixpkgs.nixlore.dev>
References: <25799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25799#issuecomment-301461993
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does:

```
$ echo $PAGER
```
say in your shell? Just wondering if you are perhaps overriding the pager via your environment?

**EDIT**: you may need to adjust that env variable as I don't think `nix-env` can automatically pick up location of `less` unless `PAGER=less` and you have it on your `$PATH`.
