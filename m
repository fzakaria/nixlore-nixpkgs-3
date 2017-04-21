From: "4levels" <4levels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOps deploy build fails when using +1000 keys - bash argument list too long
Date: Fri, 21 Apr 2017 09:08:56 +0000
Message-ID: <25057.c296136277@nixpkgs.nixlore.dev>
In-Reply-To: <25057@nixpkgs.nixlore.dev>
References: <25057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25057#issuecomment-296136277
X-GitHub-Login: 4levels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @pbogdan,

I ran the deploy task several times, so it doesn't build all the derivations anymore (it takes some time indeed as nixops seems to generate derivations and services for every single key file)
So it goes immediately to the last step (the failing bash call).

@domenkozar How would I go about testing your addition to the mentioned file?  Should I fork this repo, adjust the file and use that as -I parameter to the nixops deploy call?
Currently I'm using 
```
nixops deploy -dtest --build-only -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/nixos-16.09.tar.gz
```

As a side note: I'm still using 16.09 as somehow phpfpm is no longer available as package in 17.03 (or I haven't figured out what to do to use phpfpm in 17.03)

Kind regards,

Erik
