From: "alexandergall" <alexandergall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cloud-init: 0.7.6 -> 0.7.9 + module improvements
Date: Thu, 27 Apr 2017 07:05:50 +0000
Message-ID: <23024.c297630056@nixpkgs.nixlore.dev>
In-Reply-To: <23024@nixpkgs.nixlore.dev>
References: <23024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23024#issuecomment-297630056
X-GitHub-Login: alexandergall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the problem with `growpart`, i.e. the build recipe for `cloud-utils`
```
  buildPhase = ''
    mkdir -p $out/bin
    cp bin/growpart $out/bin/growpart
    sed -i 's|awk|gawk|' $out/bin/growpart
    sed -i 's|sed|gnused|' $out/bin/growpart
    ln -s sed $out/bin/gnused
    wrapProgram $out/bin/growpart --prefix PATH : "${stdenv.lib.makeBinPath [ gnused gawk utillinux ]}:$out/bin"
  '';
```
I don't understand the reason for the replacements, since `sed` and `awk` are already contained in the`gnused` and `gawk` packages. The line `ln -s sed $out/bin/gnused` creates a dangling symlink that actually breaks `growpart`. I've verified that the trivial
```
  buildPhase = ''
    mkdir -p $out/bin
    cp bin/growpart $out/bin/growpart
    wrapProgram $out/bin/growpart --prefix PATH : "${stdenv.lib.makeBinPath [ gnused gawk utillinux ]}"
  '';
```
works as expected.
