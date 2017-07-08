From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-foreign-env: hide warnings when setting PATH
Date: Sat, 08 Jul 2017 00:02:04 +0000
Message-ID: <27227.c313819083@nixpkgs.nixlore.dev>
In-Reply-To: <27227@nixpkgs.nixlore.dev>
References: <27227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27227#issuecomment-313819083
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would make it simple and just redirect exporting PATH to `/dev/null`:

```
if test "$key" = 'PATH'
  set -g -x PATH $PATH "$i" ^/dev/null
else
  set -g -x $key $value
end
```

It seems unlikely that future versions of fish would change the semantic of this simple expression.
Grepping the output on the other hand can break, if the message changes slightly. Also it adds more overhead due the additional grep call.
