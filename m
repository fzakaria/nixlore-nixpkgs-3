From: "nomosyn" <nomosyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building mongodb-2.6.6 fails on OS X
Date: Mon, 02 Feb 2015 12:41:24 +0000
Message-ID: <5885.c72451859@nixpkgs.nixlore.dev>
In-Reply-To: <5885@nixpkgs.nixlore.dev>
References: <5885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5885#issuecomment-72451859
X-GitHub-Login: nomosyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! 
A bit long: > 5 hours on a:
![capture d ecran 2015-02-02 a 13 32 03](https://cloud.githubusercontent.com/assets/2693150/6000593/eddf7600-aadf-11e4-9c1e-79d1eb8e0c4f.png)

but working :-)

Still, let's say you have:

```
$ nix-env -i ruby-2.2.0-p0
```

then, a `gem` that you're looking for is not found using: 
    `$ nix-env -f ~/path/to/nixpkgs/clone -qa theGemYouWant`:
So, you do:

```
$ sudo gem install theGemYouWant
```

which leads you to add something like that (below) in your `./bashrc`:
`alias binInTheGemYouWant='/nix/store/qw1sjw2a1p3yhs0yyb586p93iixgi02p-ruby-2.2.0-p0/lib/ruby/gems/2.2.0/gems/theGemYouWant/bin/./binInTheGemYouWant'`

Is there a better way to do this ?
Maybe should I move this question somewhere else ?

Thx for answers.
