From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl.bin depends on perl because of c_rehash
Date: Sat, 29 Oct 2016 09:42:20 +0000
Message-ID: <19965.c257082016@nixpkgs.nixlore.dev>
In-Reply-To: <19965@nixpkgs.nixlore.dev>
References: <19965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19965#issuecomment-257082016
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Hm, while this of course not the core issue you are indeed right I suppose. I guess this could be fixed by passing in `openssl.lib` to the nodejs derivation instead of `openssl`?

```
/nix/store/7agkqzpq2qnb1ab6gq7chmjf8x42hqcx-nodejs-6.6.0
+---/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24
|   +---/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24 [...]
+---/nix/store/ly5dbisg2h0k3xnfdbk955m3pc4knvjk-gcc-5.4.0-lib
|   +---/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24 [...]
|   +---/nix/store/ly5dbisg2h0k3xnfdbk955m3pc4knvjk-gcc-5.4.0-lib [...]
+---/nix/store/09rfjicwds107wknldxjhi3swwml1pig-http-parser-2.7.0
|   +---/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24 [...]
|   +---/nix/store/ly5dbisg2h0k3xnfdbk955m3pc4knvjk-gcc-5.4.0-lib [...]
+---/nix/store/55azyw1bcrzn8q5ganaav0cnqs2viwdn-openssl-1.0.2i
|   +---/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24 [...]
|   +---/nix/store/55azyw1bcrzn8q5ganaav0cnqs2viwdn-openssl-1.0.2i [...]
+---/nix/store/47ddkjfrphqp8zxd8cq9xa10l0xr8qkv-openssl-1.0.2i-bin
|   +---/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24 [...]
|   +---/nix/store/55azyw1bcrzn8q5ganaav0cnqs2viwdn-openssl-1.0.2i [...]
|   +---/nix/store/xcp6lrq3ynj75cqcyy7b32jgizf9jr4b-perl-5.22.2
|       +---/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24 [...]
|       +---/nix/store/zhhb02yrp03xzfrpk06ixb0gmwrjmjff-coreutils-8.25
|       |   +---/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24 [...]
|       |   +---/nix/store/6h29qi09p6p4kh04n3pyg7wa0sn7gryv-acl-2.2.52
|       |   |   +---/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24 [...]
|       |   |   +---/nix/store/scblgh0h3sh65s0rp0nv79rr82mjd6cm-attr-2.4.47
|       |   |   |   +---/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24 [...]
|       |   |   |   +---/nix/store/scblgh0h3sh65s0rp0nv79rr82mjd6cm-attr-2.4.47 [...]
|       |   |   +---/nix/store/6h29qi09p6p4kh04n3pyg7wa0sn7gryv-acl-2.2.52 [...]
|       |   +---/nix/store/zhhb02yrp03xzfrpk06ixb0gmwrjmjff-coreutils-8.25 [...]
|       +---/nix/store/xcp6lrq3ynj75cqcyy7b32jgizf9jr4b-perl-5.22.2 [...]
+---/nix/store/b5mwbrx8cldkchiqgwgkaagw91xfjr89-zlib-1.2.8
|   +---/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24 [...]
+---/nix/store/mh7snrv03k9d6pz7xz7ysc98l6r8phnl-libuv-1.9.1
|   +---/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24 [...]
|   +---/nix/store/mh7snrv03k9d6pz7xz7ysc98l6r8phnl-libuv-1.9.1 [...]
+---/nix/store/nyj6xd7s1n1w8c0xdwk5ddhi7bjcyi9x-bash-4.3-p46
|   +---/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24 [...]
|   +---/nix/store/nyj6xd7s1n1w8c0xdwk5ddhi7bjcyi9x-bash-4.3-p46 [...]
+---/nix/store/w9020qsqapllmfcdh2x686y8ng6n15mh-python-2.7.12
|   +---/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24 [...]
|   +---/nix/store/55azyw1bcrzn8q5ganaav0cnqs2viwdn-openssl-1.0.2i [...]
|   +---/nix/store/9jplq6zqlfixn2drgq07jgvcabjrmn47-bzip2-1.0.6.0.1
|   |   +---/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24 [...]
|   |   +---/nix/store/9jplq6zqlfixn2drgq07jgvcabjrmn47-bzip2-1.0.6.0.1 [...]
|   +---/nix/store/b5mwbrx8cldkchiqgwgkaagw91xfjr89-zlib-1.2.8 [...]
|   +---/nix/store/nyj6xd7s1n1w8c0xdwk5ddhi7bjcyi9x-bash-4.3-p46 [...]
|   +---/nix/store/zhhb02yrp03xzfrpk06ixb0gmwrjmjff-coreutils-8.25 [...]
|   +---/nix/store/w9020qsqapllmfcdh2x686y8ng6n15mh-python-2.7.12 [...]
+---/nix/store/7agkqzpq2qnb1ab6gq7chmjf8x42hqcx-nodejs-6.6.0 [...]
```
