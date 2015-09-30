From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: multiple package outputs(?) undocumented
Date: Wed, 30 Sep 2015 07:18:34 +0000
Message-ID: <10149.c144311711@nixpkgs.nixlore.dev>
In-Reply-To: <10149@nixpkgs.nixlore.dev>
References: <10149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10149#issuecomment-144311711
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The behavior was not documented but the idea is this. Go deals with
sources, objects, and resulting binaries. The sources and objects are
needed together usually as dependencies for libraries and applications /
servers. Rarely, as is the case with protobuf, the builder needs the native
executable output. buildGoPackage optimizes for the common case, presenting
the output to be used as a buildInput by other applications as the majority
of gopackages are libraries. Unfortunately this means that in order to get
the resulting binaries, you need to explicitly specify that you want the
bin derivation and not the default out. To also address the question of why
the outputs are [ out bin ] and not [ dev out ], its simply because
propagatedBuildInputs are hardcoded to work with "out" but not dev, and we
always want to propagate sources not binaries as the output binaries are
almost never needed in the builds. As for why all-packages contains entries
like goPackages.xxx.bin // { output = [ "bin" ]; }. We want to make sure
end users get the binaries but also make sure that their environments don't
depend on sources / objects as environments pull in all outputs in the
outputs attribute.

On Wed, Sep 30, 2015, 00:02 Robin Gloster notifications@github.com wrote:

> Adding goPackages.protobuf.bin should be enough. And yes it's happening
> due to multiple build outputs, happens afair in builGoPackage. The changes
> were made by @wkennington https://github.com/wkennington AFAIK he can
> probably explain the background and give more information.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/10149#issuecomment-144309327.
