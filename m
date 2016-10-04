From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searx: fix pyopenssl version
Date: Tue, 04 Oct 2016 13:15:00 +0000
Message-ID: <19218.c251384296@nixpkgs.nixlore.dev>
In-Reply-To: <19218@nixpkgs.nixlore.dev>
References: <19218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19218#issuecomment-251384296
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The searx expression also contains

```
   postPatch = ''
      substituteInPlace requirements.txt \
        --replace 'certifi==2015.11.20.1' 'certifi==2016.2.28' \
        --replace 'pyopenssl==0.15.1' 'pyopenssl==16.0.0'
    '';
```

Maybe remove this and also add the certifi thing to the patch?
