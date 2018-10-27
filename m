From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] get nix-writers into nixpkgs
Date: Sat, 27 Oct 2018 17:45:33 +0000
Message-ID: <49290.c433640986@nixpkgs.nixlore.dev>
In-Reply-To: <49290@nixpkgs.nixlore.dev>
References: <49290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49290#issuecomment-433640986
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think something like this needs some good use cases to be included in full. Right now a lot of them seem like they have a pretty limited use case. I'd definitely be more comfortable with some getting included if it leads to less total code in Nixpkgs.

I had a similar try at something like ```writers.write``` in #43074. ```buildTree``` does I think the same thing so that these two are equivalent:

```
write "name" { "/etc/test" = { text = "hello world"; }; }
```

```
buildTree "name" {
  "/etc/test" = writeText "test" "hello world";
} {}
```

So I think something like that is definitely useful.
