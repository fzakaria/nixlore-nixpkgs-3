From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio: wrong path fallout from multiple outputs
Date: Thu, 28 Apr 2016 14:25:11 +0000
Message-ID: <15049.c215442649@nixpkgs.nixlore.dev>
In-Reply-To: <15049@nixpkgs.nixlore.dev>
References: <15049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15049#issuecomment-215442649
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg It uses `out` and then `pkg` itself. Plus, it checks if the output has already been specified. It's easier to see in the code:

```
    if pkg.outputUnspecified or false
      then pkg.${output} or pkg.out or pkg
      else pkg;
```
