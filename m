From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.image-match: init at 1.1.2
Date: Thu, 19 Jul 2018 06:24:46 +0000
Message-ID: <43723.c406168014@nixpkgs.nixlore.dev>
In-Reply-To: <43723@nixpkgs.nixlore.dev>
References: <43723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43723#issuecomment-406168014
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh For any derivation using this package as an `*input`. They also have to make sure to set:

```
      installFlags = [ "--no-deps" ];
      doCheck = false;
```

On their derivation as well, since the settings for this derivation don't appear to propagate.

This is not really nice. Maybe we should have elasticsearch 5.0.0 packaged as well in nixpkgs then?
