From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gradle dist - Failed to load native library 'libnative-platform.so' for Linux amd64
Date: Thu, 08 Feb 2018 14:17:52 +0000
Message-ID: <34707.c364124663@nixpkgs.nixlore.dev>
In-Reply-To: <34707@nixpkgs.nixlore.dev>
References: <34707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34707#issuecomment-364124663
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus Your suggestion worked in the end by setting `GRADLE_USER_HOME` I just did not apply at the right place, had to go before `gradle dist`:

```
  buildPhase = ''
    export GRADLE_USER_HOME="/tmp"
    gradle dist
  '';
```

Thank you. I think the issue can be closed now.
