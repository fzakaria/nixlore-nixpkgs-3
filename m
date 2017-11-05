From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fish prints error on startup
Date: Sun, 05 Nov 2017 23:39:32 +0000
Message-ID: <30645.c342015652@nixpkgs.nixlore.dev>
In-Reply-To: <30645@nixpkgs.nixlore.dev>
References: <30645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30645#issuecomment-342015652
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@therealpxc Sure. Something like this should do:

```fish
set ignore PATH _

if test "$key" = 'PATH'
  set value (echo $value | tr ':' '\n')
end

if contains $key $ignore
  set -g -x $key $value ^/dev/null
else
  set -g -x $key $value
end
```

While we are at it, are there any other warnings?
