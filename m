From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide `buildGoPackage` function with $GOPATH setuphook
Date: Tue, 13 May 2014 06:54:41 +0000
Message-ID: <1131.c42922950@nixpkgs.nixlore.dev>
In-Reply-To: <1131@nixpkgs.nixlore.dev>
References: <1131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1131#issuecomment-42922950
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can take a stab at this.

Here's what I had in mind in terms of usage:

```
go-update = buildGoPackage (fetchgit {
  url = "https://github.com/inconshreveable/go-update";
  rev = "3f04666667";
  sha256 = "34647689a50b9d12e85a280d9034cc1772079163481c4778ee4b3e6c4b41e2f4";
});
```

That is, it would merely wrap another derivation. How does that sound?

I had an alternative idea that's a little more elaborate:

```
go-update = buildGoPackage {
  url = "https://github.com/inconshreveable/go-update";
  rev = "3f04666667";
  sha256 = "34647689a50b9d12e85a280d9034cc1772079163481c4778ee4b3e6c4b41e2f4";
};
```

I could infer the repository type just as `go get` does.

I could see value in both approaches - if only I could come up with decent names...
