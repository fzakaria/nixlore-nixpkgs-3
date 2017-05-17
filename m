From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.6 depends on ld at run-time
Date: Wed, 17 May 2017 12:45:33 +0000
Message-ID: <25763.c302078677@nixpkgs.nixlore.dev>
In-Reply-To: <25763@nixpkgs.nixlore.dev>
References: <25763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25763#issuecomment-302078677
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would require wrapping the Python interpreter which I prefer not to

As another data point, wrapping the python interpreter would be a big annoyance on Darwin, which doesn't allow shebang destinations (which is pretty much the main thing the python interpreter is used for) to themselves be shebang'd scripts. So basically it would break everything unless we did https://github.com/NixOS/nixpkgs/issues/23018 as well.
