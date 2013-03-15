From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wicd failure
Date: Fri, 15 Mar 2013 17:22:41 +0000
Message-ID: <379.c14973715@nixpkgs.nixlore.dev>
In-Reply-To: <379@nixpkgs.nixlore.dev>
References: <379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379#issuecomment-14973715
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cillianderoiste: I was writing too subtle. The thing is that packages certainly _should_ run without any PYTHONPATH in your environment, but setting it can make such errors disappear (when a package is missing in wrapper but is in your env's PYTHONPATH). I suspect this was the reason why you get no errors and I do. You can try running the commands with cleared environment. Our closures should be binary equal, so the only thing that can cause this is some kind of impurity.
