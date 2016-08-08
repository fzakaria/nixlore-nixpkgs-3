From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vagrant error when adding images since 1.8.4
Date: Mon, 08 Aug 2016 16:30:43 +0000
Message-ID: <17300.c238292310@nixpkgs.nixlore.dev>
In-Reply-To: <17300@nixpkgs.nixlore.dev>
References: <17300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17300#issuecomment-238292310
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I can't seem to find any gems for bsdtar or libarchive in vagrant. Also, it looks like they `apt-get install bsdtar` for [their CI](https://github.com/mitchellh/vagrant/blob/d7c43723ff7d9593d8f3920780067ccdfd84c3e8/.travis.yml#L13), so I don't think they are using a gem for it, at least on Linux.

Since they are just using a Ruby subprocess that calls "bsdtar", wouldn't there have to be a binary in their PATH called exactly `bsdtar`?

Thanks for the tip, I'm not very experienced in Ruby :)
