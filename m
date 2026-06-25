From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How can I undefine a systemd option
Date: Thu, 25 Jun 2026 01:18:03 +0000
Message-ID: <84955.c4794986755@nixpkgs.nixlore.dev>
In-Reply-To: <84955@nixpkgs.nixlore.dev>
References: <84955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84955#issuecomment-4794986755
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else digging this issue up via their search engine:

Drop-in overrides work by declaring the relevant setting with an empty value:

```
[section]
Foo=
Foo=Bar
```

In NixOS, this can be achieved using `section.Foo = [ "" "Bar" ]`. 

The empty String *is* allowed despite what the option type might suggest. `null` is not allowed however! This was a bit counter-intuitive for me; I tried `null` first.
