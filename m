From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenCV contrib python build fails
Date: Wed, 07 Jun 2017 17:33:32 +0000
Message-ID: <26304.c306868414@nixpkgs.nixlore.dev>
In-Reply-To: <26304@nixpkgs.nixlore.dev>
References: <26304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26304#issuecomment-306868414
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexozer , I'd say this seems like a NixOS specific problem. The package is trying to iterate over a set of files that doesn't exist under the current directory. I'd use `sed` to change this line:
https://github.com/opencv/opencv/blob/master/modules/python/src2/gen2.py#L953
like so:

```
sed -e 's|/Users/vp/tmp|/tmp|g' -i ${pkgs.opencv_contrib}/modules/python/src2/gen2.py
```

and this line:
https://github.com/opencv/opencv/blob/master/modules/python/src2/hdr_parser.py#L8-L20
to

```
sed -e '(do something here -- on vacation)' -i ${pkgs.opencv_contrib}/modules/python/src2/gen2.py
```
