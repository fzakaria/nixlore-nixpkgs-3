From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Several issues in ACME certificates
Date: Fri, 17 Apr 2020 22:27:05 +0000
Message-ID: <84633.c615491264@nixpkgs.nixlore.dev>
In-Reply-To: <84633@nixpkgs.nixlore.dev>
References: <84633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84633#issuecomment-615491264
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See [my previous comment](https://github.com/NixOS/nixpkgs/issues/84633#issuecomment-6131654950) for a simple way to address renewing certificates on changed settings without any complicated hacks or manual comparisons.

@emilazy : I implemented that, but I’m not satisfied, because it breaks the reusePrivateKey option. I had a look at the code from lego, and the only way I found to honor this option is to have a `/var/lib/acme/.lego/${certname}` (so no hash), and a conditional run like this (pseudo bash code):
```
if (no existing dir); then
  lego run ...
elif (important parameter changed); then
  lego renew --days 0 ...
else
  lego renew --days ${cfg.validMinDays}
fi
```

The reason being that `lego run` will *always* recreate a new private key and all else, regardless of the content of the directory.

If I use a hashed key like you suggested, then it will always be empty at the first run. I can trick and copy the files from the old location, but I feel a scenario like above where I compute the hash to determine the `(important parameter changed)` and store it in the state directory would be more clean.

Does that sound good to you?
