From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.sessionVariables conflict prevents nixos-rebuild
Date: Sun, 06 Nov 2016 23:51:07 +0000
Message-ID: <20225.c258721255@nixpkgs.nixlore.dev>
In-Reply-To: <20225@nixpkgs.nixlore.dev>
References: <20225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20225#issuecomment-258721255
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot that `either`s didn't merge well, sorry for the trouble.

#20228 should improve the situation, but it will not work for cases where definitions are using different types.

Example, this will merge:

```
environment.sessionVariables.LD_LIBRARY_PATH = [ "foo" ];
environment.sessionVariables.LD_LIBRARY_PATH = [ "bar" ];
```

But this will not:

```
environment.sessionVariables.LD_LIBRARY_PATH = [ "foo" ];
environment.sessionVariables.LD_LIBRARY_PATH = "bar";
```
