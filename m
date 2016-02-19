From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium/plugins: use jq for extracting the Flash version
Date: Fri, 19 Feb 2016 00:13:35 +0000
Message-ID: <13094.c185988676@nixpkgs.nixlore.dev>
In-Reply-To: <13094@nixpkgs.nixlore.dev>
References: <13094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13094#issuecomment-185988676
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rather would like to see `jshon` here, because it doesn't seem to implement a turing-complete language and by default returns with exit code 1 if a key isn't found, for example the `jq` command you use here will just return `null` if there is no such key in the object.

On the other hand `jshon` does return exit code 1 if it is unable to find the key, see here:
``` shellsession
$ jshon -e versionn -u < testfile.json
parse error: type 'object' has no elements to extract (arg 4)
```
