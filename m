From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.lazy_import: init at 0.2.2
Date: Thu, 10 Oct 2019 22:21:38 +0000
Message-ID: <70921.c540823603@nixpkgs.nixlore.dev>
In-Reply-To: <70921@nixpkgs.nixlore.dev>
References: <70921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70921#issuecomment-540823603
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The automatic test runner isn't finding anything - you need to add a custom `checkPhase`:

```
  checkPhase = ''
    cd lazy_import
    pytest --boxed
  '';
```
