From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go get x509: failed to load system roots and no roots provided
Date: Tue, 06 Sep 2016 13:51:44 +0000
Message-ID: <10875.c244956407@nixpkgs.nixlore.dev>
In-Reply-To: <10875@nixpkgs.nixlore.dev>
References: <10875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10875#issuecomment-244956407
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yo I didn't get very far trying to figure this out. The thing with putting the certs into `/etc` didn't help for me. I've been using the following test case:

``` go
package main
import ( "fmt"; "net/http")
func main() { fmt.Println(http.Get("https://nixos.org/channels/nixos-unstable/git-revision")) }
```

It fails with the error message in the issue title.

Trying to dtrace (I'm not very good with OS X) it, I noticed that it works when running as root. Unclear what the deal is, looks like there's some certificate data scrolling past in the trace either way.

Does go1.7 change the behavior? I haven't been able to get it to build so far.
