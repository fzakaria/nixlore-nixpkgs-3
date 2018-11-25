From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.61.1 -> 7.62.0
Date: Sun, 25 Nov 2018 12:25:28 +0000
Message-ID: <49514.c441436764@nixpkgs.nixlore.dev>
In-Reply-To: <49514@nixpkgs.nixlore.dev>
References: <49514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49514#issuecomment-441436764
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this update curl no longer accepts http URL by IPv6 address.  That's a bug, right?
```
$ curl 'http://[fd60:cc69:b537:1:96d:6b5:3a83:e4fa]'
curl: (3) URL using bad/illegal format or missing URL
```

(example taken from our [failing ipv6 test](https://hydra.nixos.org/build/84739243))
