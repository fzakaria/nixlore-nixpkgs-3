From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WHERE GONE bumblebee.extraDeviceOptions ???
Date: Tue, 08 Dec 2015 16:05:11 +0000
Message-ID: <11543.c162929353@nixpkgs.nixlore.dev>
In-Reply-To: <11543@nixpkgs.nixlore.dev>
References: <11543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11543#issuecomment-162929353
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _think_ we actually can with a clever hack, e.g.

```
{ ..., oldOption ? null, ... }: # or other default which would be unexpected for the old option

if oldOption != null then abort "Use newOption instead" else
...
```
