From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Submit/php fpm
Date: Tue, 04 Mar 2014 15:51:44 +0000
Message-ID: <487.c36638718@nixpkgs.nixlore.dev>
In-Reply-To: <487@nixpkgs.nixlore.dev>
References: <487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487#issuecomment-36638718
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shlevy: I totally agree on the policy in the general case. But it adds bloat. PHP is impure in many ways: location of session files, php ini options, exact versions - the biggest problem was upgrade from 5.2 (outdated long time ago and unmaintained thus it was dropped long time ago) to 5.3 From that PHP devs said that there will be no more such big breakage. The main problem is that server systems tend to use settings like "ignore all errors" - thus if something break you may only notice by accident..

But I agree that thinking about refactoring could make sense. This patch was written with 6.2 in mind which had totally different php-fpm syntax (/etc/some-xml-file).

Now it could make sense to move the code generating the nixos config into the nixos directory or module. The PHP expression code itself doesn't differ much (except the path of the sample ini file) - this is the only thing which should be checked. It just happened that there was no reason to split - because it worked that well in the past for me.

But why have 3 files to review if 1 get the job done mainly duplicating the src attr?
