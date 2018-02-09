From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python applications to fix before release
Date: Fri, 09 Feb 2018 22:10:02 +0000
Message-ID: <34775.c364583807@nixpkgs.nixlore.dev>
In-Reply-To: <34775@nixpkgs.nixlore.dev>
References: <34775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34775#issuecomment-364583807
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you accept something like this?
```
patchPhase = ''
  sed 's/>=\([0-9]\.\?\)\+\( \?, \?<\([0-9]\.\?\)\+\)\?//' -i setup.py
'';
```
mitmproxy builds and passes all the tests once the constaints are removed.
