From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell with `jre` pulls `jdk`
Date: Fri, 13 Sep 2019 10:13:25 +0000
Message-ID: <22140.c531182232@nixpkgs.nixlore.dev>
In-Reply-To: <22140@nixpkgs.nixlore.dev>
References: <22140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22140#issuecomment-531182232
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now on unstable `jre.out != jdk`.

```
> nix-build -A jre
/nix/store/i339q77asyabl778krxsn8753b8ka7ch-openjdk-8u222-ga-jre
> nix-build -A jdk
/nix/store/slhhdgmb2jnr6wcx9yaf9hw7iw5y4kns-openjdk-8u222-ga
```

And the JDK has the JRE as a dependency, not the other way around:

```
> nix-store -q -qR $(nix-build -A jre) | grep jdk
/nix/store/3wwrn9mrxbnajdknw781c34smxw24z3f-gnome-vfs-2.24.4
/nix/store/i339q77asyabl778krxsn8753b8ka7ch-openjdk-8u222-ga-jre
> nix-store -q -qR $(nix-build -A jdk) | grep jdk
/nix/store/3wwrn9mrxbnajdknw781c34smxw24z3f-gnome-vfs-2.24.4
/nix/store/i339q77asyabl778krxsn8753b8ka7ch-openjdk-8u222-ga-jre
/nix/store/slhhdgmb2jnr6wcx9yaf9hw7iw5y4kns-openjdk-8u222-ga
```

So things seem fine, right?
