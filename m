From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't conflate dependencies in `setup.sh`
Date: Sat, 08 Nov 2014 19:04:50 +0000
Message-ID: <4855.c62271083@nixpkgs.nixlore.dev>
In-Reply-To: <4855@nixpkgs.nixlore.dev>
References: <4855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4855#issuecomment-62271083
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this sedscript should be sufficient:

```
s/buildInput/input/;s/BuildInput/Input/;s/nativeInput/buildInput;s/propagatedInput/hostInput/;s/propagatedNativeInput/propagatedBuildInput/
```

It catches the other variations, e.g. extraNativeBuildInputs.
