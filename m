From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: add a binary wheel release for Darwin
Date: Thu, 15 Mar 2018 16:52:21 +0000
Message-ID: <37044.c373446584@nixpkgs.nixlore.dev>
In-Reply-To: <37044@nixpkgs.nixlore.dev>
References: <37044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37044#issuecomment-373446584
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar [py27 still has issues when Keras tries to load it](https://gist.github.com/lukeadams/56550ec2b07a333a6fc147156ec403b6).
```
install_name_tool -id "$out/lib/python2.7/site-packages/tensorflow/python/_pywrap_tensorflow_internal.so" "$out/lib/python2.7/site-packages/tensorflow/python/_pywrap_tensorflow_internal.so"
```
should fix the error. Testing right now...


[py36 works though!](https://gist.github.com/lukeadams/3d96c9e435ccfb6eacfec6725320c4f1)
