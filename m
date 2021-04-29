From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add bisq
Date: Thu, 29 Apr 2021 06:34:07 +0000
Message-ID: <69807.c828975803@nixpkgs.nixlore.dev>
In-Reply-To: <69807@nixpkgs.nixlore.dev>
References: <69807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69807#issuecomment-828975803
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`copyDesktopItems` is not available on the stable branch yet, so you need to get NUR use unstable:

```
nixpkgs.config = {
    ...
    packageOverrides = pkgs: {
      nur = ... { pkgs = unstable; };
    };
  };
```
