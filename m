From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroku fails to run due to invalid interpreter
Date: Fri, 06 May 2016 09:26:51 +0000
Message-ID: <15262.c217395851@nixpkgs.nixlore.dev>
In-Reply-To: <15262@nixpkgs.nixlore.dev>
References: <15262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15262#issuecomment-217395851
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it looks more like the `heroku` package is a ruby script that then downloads a go binary, which then depending on which subcomming is being called, either handles it itself or calls back out to another program (the binary with the invalid interpreter). Yikes. Which kind of makes me wonder if this actually ever worked?
