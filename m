From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Ulauncher
Date: Wed, 27 Feb 2019 22:46:49 +0000
Message-ID: <51049.c468061809@nixpkgs.nixlore.dev>
In-Reply-To: <51049@nixpkgs.nixlore.dev>
References: <51049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51049#issuecomment-468061809
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just so we are on the same page, this is what I am currently using to build ulauncher: [gist](https://gist.github.com/aaronduino/ae08c232c4cf88132a5fe979038499a5)

I replaced the version substitution code to put the version number where I think the ulauncher source code intends for it to be put. Doing so does not break the build.

```diff
- substituteInPlace setup.py --replace "%VERSION%" "${version}"
+ substituteInPlace ulauncher/config.py --replace "VERSION" "${version}"
```
