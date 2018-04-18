From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shutter: can't export screenshots
Date: Wed, 18 Apr 2018 11:37:59 +0000
Message-ID: <39103.c382357227@nixpkgs.nixlore.dev>
In-Reply-To: <39103@nixpkgs.nixlore.dev>
References: <39103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39103#issuecomment-382357227
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be due to 

```
$ shutter
...
### take screenshot
### select screenshot -> export and select a provider
*** unhandled exception in callback:
***   Can't locate Encode/Locale.pm in @INC (you may need to install the Encode::Locale module) (@INC contains: /nix/store/...
```

I don't know what the "matching plugins" are. Loading plugins at startup seems slow, but it's always been like that for me.
