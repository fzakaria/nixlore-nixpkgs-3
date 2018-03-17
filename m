From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restore ability to build Nix from a git checkout
Date: Sat, 17 Mar 2018 16:23:15 +0000
Message-ID: <37201.c373932810@nixpkgs.nixlore.dev>
In-Reply-To: <37201@nixpkgs.nixlore.dev>
References: <37201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37201#issuecomment-373932810
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That override should work but due to how the "common" attributes are constructed the "fromGit" change will have no effect. The result is the derivation missing hte "nativeBuildInputs" required.

There is still an override that works, requires adding those dependencies in manually:

~~~
nixUnstable = super.nixUnstable.overrideAttrs (oldAttrs: rec
  {
    rev = "48662d151bdf4a38670897beacea9d1bd750376a";

    src = self.fetchgit
    {
      rev = "48662d151bdf4a38670897beacea9d1bd750376a";
      url = "https://github.com/NixOS/nix.git";
      sha256 = "0avrdd5k138s2zlrwabxd60dz8jzhil0z29sdqs1g1cm5yxx83cp";
    };

    nativeBuildInputs = with self; [ autoreconfHook autoconf-archive bison flex libxml2 libxslt docbook5 docbook5_xsl pkgconfig boost ];
});
~~~

Still, the nix derivation should support overriding "fromGit" as expected.
