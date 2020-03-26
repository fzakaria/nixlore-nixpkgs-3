From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak SSL Certificate problem
Date: Thu, 26 Mar 2020 21:07:22 +0000
Message-ID: <82422.c604687130@nixpkgs.nixlore.dev>
In-Reply-To: <82422@nixpkgs.nixlore.dev>
References: <82422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82422#issuecomment-604687130
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the following overlay:

```nix
(self: super: {
  flatpak = super.flatpak.override {
    p11-kit = super.p11-kit.overrideAttrs (attrs: rec {
      version = "0.23.18.1";
      src = super.fetchFromGitHub {
        owner = "p11-glue";
        repo = attrs.pname;
        rev = version;
        sha256 = "0l4ndipcbikblfjz729zkscvni5lzdzvbvsar2538pylw556rx73";
      };
    });
  };
})
```

but the simple reproduction still fails:

https://github.com/p11-glue/p11-kit/issues/275#issue-556837079

Did it work for you with flatpak 1.4?
