From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add NVIDIA licenses
Date: Wed, 18 Aug 2021 22:42:20 +0000
Message-ID: <76233.c901476185@nixpkgs.nixlore.dev>
In-Reply-To: <76233@nixpkgs.nixlore.dev>
References: <76233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76233#issuecomment-901476185
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just learned (though you all, probably, already knew) about `derivation`'s options

```
        preferLocalBuild = true;
        allowSubstitutes = false;
```

So it seems that most of the needed infrastructure has always been there, the remaining part being (1) some filters for the public cache that would reject to store any legally-dubious derivations and (2) ensuring that pytorch and alike do not link statically any licensed artifacts but only reference them indirectly in Runpaths.

Right now these options are not set for `cudatoolkit` nor for any other NVIDIA packages. Is there any reason they are not set? Why don't we start with them?
