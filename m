From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs manual: advise against overriding whole phases
Date: Sun, 04 Jun 2017 00:54:47 +0000
Message-ID: <26345.c306010508@nixpkgs.nixlore.dev>
In-Reply-To: <26345@nixpkgs.nixlore.dev>
References: <26345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26345#issuecomment-306010508
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doc/stdenv.xml also contains [this](https://github.com/vcunat/nixpkgs/blob/8c6fada372dba386c25e209a4dff440e2da5a0be/doc/stdenv.xml#L66) example:
```
stdenv.mkDerivation {
  name = "fnord-4.5";
  ...
  buildPhase = ''
    gcc foo.c -o foo
  '';
  installPhase = ''
    mkdir -p $out/bin
    cp foo $out/bin
  '';
}
```
If redefining `installPhase` is not the right thing to do, then this example should be changed. However (as a newcomer to nixpkgs) I prefer @layus's solution. Keep the simple example for the simple package simple.
