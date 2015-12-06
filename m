From: "maggesi" <maggesi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname is broken
Date: Sun, 06 Dec 2015 14:24:56 +0000
Message-ID: <1248.c162320841@nixpkgs.nixlore.dev>
In-Reply-To: <1248@nixpkgs.nixlore.dev>
References: <1248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1248#issuecomment-162320841
X-GitHub-Login: maggesi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a recent upgrade (possibly after switching to NixOS 15.09, not sure) I have this problem again.

```
$ hostname
crystal

$ time hostname -v -s
gethostname()=`crystal'
Resolving `crystal' ...
hostname: Host name lookup failure

real    0m25.035s
user    0m0.000s
sys 0m0.002s
```

I have this in `configuration.nix`

```
networking.hostName = "crystal";
```

I noticed it because emacs takes a long time to startup.
This occurs to me inside a virtualbox machine.
