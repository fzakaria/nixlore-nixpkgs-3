From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Wed, 13 Sep 2017 17:20:42 +0000
Message-ID: <29295.c329237564@nixpkgs.nixlore.dev>
In-Reply-To: <29295@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#issuecomment-329237564
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this method allow customizing/overriding everything in .gitolite.rc?

It should be possible to customize everything, but it would require some Perl knowledge. (For example, removing items from a list is a bit more complex than adding them.)

> As in, here are no drawbacks by this "append" style of manipulating the config file?

Well, if the structure of the configuration defined in the (default) `.gitolite.rc` changes, then the overrides may stop working. Other than that, I think it's safe.

> Having multiple (...) sections in the file is OK etc.?

Yes. They are just expressions; the last expression in the file determines its return value, which should be non-zero.

> But still the file will be writeable, only to be overwritten on every service start. Could we instead make .gitolite.rc a symlink to /nix/store/...-gitolite.rc?

I don't know a proper way of implementing it. Can we run `gitolite print-default-rc` during the configuration build, and save the result in the store? I have a feeling this would be much more difficult than my current implementation.
