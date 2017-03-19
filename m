From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: We have a ton of Erlang interpreters and even more top-level attributes for them
Date: Sun, 19 Mar 2017 18:28:11 +0000
Message-ID: <24047.c287636479@nixpkgs.nixlore.dev>
In-Reply-To: <24047@nixpkgs.nixlore.dev>
References: <24047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24047#issuecomment-287636479
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@butterflya I'd love for this sort of thing to be automatically enforceable but I don't know how to do it and it's still wasting me a bunch of time right now so I'd like to do something about the short term 😄 either way your points seem fine but it gets harder in the case of nixpkgs when we have all sorts of variants of packages that can happily coexist if we want them to.

@mdaiter yeah, I won't presume to know how the erlang ecosystem works. However, a lot of nixpkgs comes into being by people who don't quite understand how things work copying and pasting things around, so it's hard to judge when I see a big combinatorial explosion of odbc/java/erlang versions whether that was intentional for the right reasons or someone just thought "that's how it's done when you add a new version".

Either way, point taken about things being used. The policy I'd aim for is that if another nixpkgs package uses an interpreter version (and can't be upgraded to a newer one), then we keep the interpreter, otherwise it goes away. That's I think how we generally approach it elsewhere, even though I don't think anyone's written down such a policy.

So:

* R14.nix seems completely unreferenced in _any_ Nix expression in nixpkgs
* `erlangR16` is used by couchdb
* `erlangR16_odbc` doesn't appear to be referenced anywhere in any other expression
* `erlang_basho_R16B02` is used as you say by Riak and Stanchion
* `erlang_basho_R16B02_odbc` is unused
* `erlangR17` is used by `yaws`
* `erlangR17_odbc`, `erlangR17_javac`, and `erlangR17_odbc_javac` are unused
* `erlangR18` is the default value of erlang (and thus used all over the place)
* `erlangR18_odbc`, `erlangR18_javac`, and `erlangR18_odbc_java` are aliases for the unversioned counterparts, but neither the versioned nor the unversioned counterparts seem referenced anywhere
* `erlangR19` and the usual three variants appear unused.

My inclination would be as follows:
1. ~~Kill R14.nix with fire since nobody even has any way to notice today~~ (this is already done)
2. Kill unused variants of older versions. This would be `R16_odbc`, `basho_R16B02_odc`, `erlangR17_odbc`, `erlangR17_javac`, and `erlangR17_odbc_javac`. For now I'll consider R18 and R19 "current".
3. Ideally leave a comment trying to dissuade future people from blindly copying the odbc/javac combinations into top-level attributes, as each of them boils down to a fair amount of build work for Hydra and folks trying to test changes, and seem to largely be unreferenced except perhaps in (invisible to us) local deployments. I'd like the policy to be to justify keeping all the combinations in a comment rather than to default to keeping them around.

Thoughts? I'm happy to delete the things I'm proposing and to add relevant comments if y'all are okay with it.
