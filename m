From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa 8.0.5 fails to build
Date: Thu, 29 Oct 2015 09:12:12 +0000
Message-ID: <10246.c152122117@nixpkgs.nixlore.dev>
In-Reply-To: <10246@nixpkgs.nixlore.dev>
References: <10246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10246#issuecomment-152122117
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because `vips` only builds on linux right now.  You can discover this by looking at the `vips` expression, where you'll see the line:

```
platforms = platforms.linux;
```
