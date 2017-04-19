From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages: Add `hpack` to configure phase
Date: Wed, 19 Apr 2017 02:33:52 +0000
Message-ID: <25010.c295045504@nixpkgs.nixlore.dev>
In-Reply-To: <25010@nixpkgs.nixlore.dev>
References: <25010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25010#issuecomment-295045504
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, the manual patch of packages that only have an `hpack` file currently looks like this:

```
          buildTools = [ self.hpack ];
          preConfigure = ''hpack'';
```

So it shouldn’t be a lot of work to integrate it into `generic-builder.nix`.
