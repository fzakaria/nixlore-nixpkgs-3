From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.maintainers: maintainer is now a set
Date: Tue, 27 Feb 2018 14:31:31 +0000
Message-ID: <34842.c368896552@nixpkgs.nixlore.dev>
In-Reply-To: <34842@nixpkgs.nixlore.dev>
References: <34842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34842#issuecomment-368896552
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it rustle your jimmies if I reformatted the whole thing to be a uniform, extensible object?

```
{ foo = {
  name = "Profpatsch";
  email = "my@email.com";
  github = "Profpatsch";
  wiki = "Profpatsch";
}; }
```

This way there is no special-casing necessary and other fields can be added once the need arises (and tooling doesn’t have to make sense of every single field).
