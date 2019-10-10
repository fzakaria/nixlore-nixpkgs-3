From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swipl: include GUI tools
Date: Thu, 10 Oct 2019 16:55:07 +0000
Message-ID: <70724.c540677306@nixpkgs.nixlore.dev>
In-Reply-To: <70724@nixpkgs.nixlore.dev>
References: <70724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70724#issuecomment-540677306
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, now on darwin, if you do `swiPrologWithGui` you'll just get the none-gui version, which isn't a good experience. We'll probably want to edit the supported platforms to reflect this
```
meta = ... {
  platforms = with platforms; linux ++ lib.optional !withGui darwin;
  ...
};
```

this way darwin will get a "this is not a supported platform" when trying to build, it will also make hydra avoid building the gui version 

@worldofpeace thoughts?
