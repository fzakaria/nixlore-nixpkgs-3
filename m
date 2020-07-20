From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sonic-pi crashes
Date: Mon, 20 Jul 2020 09:26:31 +0000
Message-ID: <79087.c660913526@nixpkgs.nixlore.dev>
In-Reply-To: <79087@nixpkgs.nixlore.dev>
References: <79087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79087#issuecomment-660913526
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have a working Jack setup? That is required for SonicPi to start. See: https://github.com/NixOS/nixpkgs/pull/82043#issuecomment-636470268

I start sonic-pi like this: 

```
#!/usr/bin/env bash
jackd -d alsa -d hw:1 &
pid=$!
sleep 1
sonic-pi
pkill jackd
wait $pid
```

The `-d hw:1` is the audio card used and depends on your hardware setup.
