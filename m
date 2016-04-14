From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated for 2+ weeks
Date: Thu, 14 Apr 2016 10:18:17 +0000
Message-ID: <14595.c209866424@nixpkgs.nixlore.dev>
In-Reply-To: <14595@nixpkgs.nixlore.dev>
References: <14595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14595#issuecomment-209866424
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

64-bit OVA build is failing: http://hydra.nixos.org/build/34515901/nixlog/11/raw

I suppose our mutiple-output multilib gcc is broken, possibly due to this in GCC's builder (being unconditional):

```
ln -s lib "$lib/lib64" # for *.la
```
