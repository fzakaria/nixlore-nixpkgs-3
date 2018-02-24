From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests: broken for docker-tools and kubernetes
Date: Sat, 24 Feb 2018 23:58:20 +0000
Message-ID: <35505.c368270147@nixpkgs.nixlore.dev>
In-Reply-To: <35505@nixpkgs.nixlore.dev>
References: <35505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35505#issuecomment-368270147
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an example of what I think is wrong with dockerTools.tarsum. Given a tar file on stdin, it should print a checksum on stdout but results in an error:
```
$ /nix/store/imqk28cx0kc0y3br3qycqicq7yc8j4qm-tarsum < /tmp/test.tar
archive/tar: missed writing 399 bytes
```
