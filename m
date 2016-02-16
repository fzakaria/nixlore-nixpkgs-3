From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.5-pip is missing bin/pip
Date: Tue, 16 Feb 2016 15:29:25 +0000
Message-ID: <12190.c184729110@nixpkgs.nixlore.dev>
In-Reply-To: <12190@nixpkgs.nixlore.dev>
References: <12190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12190#issuecomment-184729110
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW my flag solution seems most "right" to me (because it's a "small hack" into the otherwise normal pip building as a Python package), but I don't have any strong preference. Not adding `installFlags` argument would lead to excessive copy-paste though (in particular of that call to pip with lots of flags) which I like less than e.g. using `bootstrapped_pip`.
