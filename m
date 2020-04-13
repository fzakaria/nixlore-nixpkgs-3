From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptags: init at 0.3.2
Date: Mon, 13 Apr 2020 17:59:28 +0000
Message-ID: <85112.c613015882@nixpkgs.nixlore.dev>
In-Reply-To: <85112@nixpkgs.nixlore.dev>
References: <85112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85112#issuecomment-613015882
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Call : cd .; git ls-files --cached --exclude-standard
```
looks like a lot of these tests call shell code on programs that don't exist.

I think you could just make the checkPhase:
```
  checkPhase = ''
    $out/bin/ptags --help > /dev/null
  '';
```
just to make sure it's not trivially broken @bhipple
