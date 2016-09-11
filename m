From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5 impurities break some apps, reporting symbol lookup errors
Date: Sun, 11 Sep 2016 13:55:02 +0000
Message-ID: <17448.c246181441@nixpkgs.nixlore.dev>
In-Reply-To: <17448@nixpkgs.nixlore.dev>
References: <17448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17448#issuecomment-246181441
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't mean to push you, but if you have some ideas... I suspect you know significantly more than me about this, and I'd really like to resolve issues like this.

At a minimum, it needs to be wrapped with `wrapQtProgram`. That should reset the environment variables that cause the problem.
