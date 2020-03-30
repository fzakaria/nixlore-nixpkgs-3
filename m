From: "mbarak" <mbarak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package ruby-debug-ide
Date: Mon, 30 Mar 2020 20:29:15 +0000
Message-ID: <83779.c606231239@nixpkgs.nixlore.dev>
In-Reply-To: <83779@nixpkgs.nixlore.dev>
References: <83779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83779#issuecomment-606231239
X-GitHub-Login: mbarak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another question, how do I set an environment variable before the build?

I tried doing this:
```
bundlerApp { <snipped> } // { NO_EXT=true }
```
I tried doing this
```
bundlerApp {
...

  preBuild = ''
    export NO_EXT=1
  '';
  postBuild = ''
    export NO_EXT=1
  '';
...
}
```
(i added a `preBuild` step locally just for this)
