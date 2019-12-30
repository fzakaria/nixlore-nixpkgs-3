From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vagrant broken by rubygems 3.1.2 upgrade: uninitialized constant I18n::Config (NameError)
Date: Mon, 30 Dec 2019 14:18:52 +0000
Message-ID: <76629.c569691016@nixpkgs.nixlore.dev>
In-Reply-To: <76629@nixpkgs.nixlore.dev>
References: <76629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76629#issuecomment-569691016
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just took a look at this as well (please note that I'm not a ruby developer, so I may be missing something).

`rubygems` 3.1.x seems to require bundler now[1] and vendors bundler 2.1.2[2] in version 3.1.2, however ruby 2.6 vendors bundler 1.17, so there's probably some kind of mismatch when using rubygems 3.1.2.

Not sure, but would it make sense to add different rubygems versions for different ruby versions?

[1] https://github.com/rubygems/rubygems/releases/tag/v3.1.0
[2] https://github.com/rubygems/rubygems/releases/tag/v3.1.2
