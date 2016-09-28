From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rewrite chroot-user.rb in C/C++
Date: Wed, 28 Sep 2016 19:09:47 +0000
Message-ID: <19047.c250268594@nixpkgs.nixlore.dev>
In-Reply-To: <19047@nixpkgs.nixlore.dev>
References: <19047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19047#issuecomment-250268594
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda Multiple user apps use uid and username for their purposes -- we don't want to lie to them. I can't give a complete example (I remember that Steam breaks) but for example we have `/run/user/UID` directories which apps can find based on uid.
