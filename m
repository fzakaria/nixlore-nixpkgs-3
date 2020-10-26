From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make netrc actually useful
Date: Mon, 26 Oct 2020 23:15:31 +0000
Message-ID: <41000.c716875376@nixpkgs.nixlore.dev>
In-Reply-To: <41000@nixpkgs.nixlore.dev>
References: <41000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41000#issuecomment-716875376
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I wanted to make it clear for users by always allowing usage of fetchurl and have it use netrc as much as it can (nonmirrors). That way the docs on netrc-file can be straightforward. Otherwise we need to instruct people to differentiate between the two. Use the buildin.fetchurl if you want to use netrc and use fetchurl. That sounds very confusing to me. All examples are (and will) be written using fetchurl while the docs refer to something called netrc option, which will not work with the examples because this option requires buildin.fetchurl.

That said, it has been quite a while, so I'm not sure what has changed in the meantime.

Making all 2nix tools use builtin sounds like a good idea, but I'd rather have the netrc-supporting variant be the default.

My take on this was to make the builtin be used when possible and fallback to curl. That way all 2nix tools automatically support netrc. The netrc documentation doesn't need to mention builtin vs nonbuiltin. Examples will all just work.

But I might be lacking an overview on what the best approach is.
