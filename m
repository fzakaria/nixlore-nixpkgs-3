From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: djv
Date: Sat, 31 Jul 2021 14:12:35 +0000
Message-ID: <68937.c890354735@nixpkgs.nixlore.dev>
In-Reply-To: <68937@nixpkgs.nixlore.dev>
References: <68937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68937#issuecomment-890354735
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this a shot in my https://github.com/blitz/nixpkgs/tree/djv branch.

It's reasonably close to building. I think it just needs to incorporate the OpenColorIO (OCIO) changes from `etc/SuperBuild/cmake/Modules/BuildOCIO.cmake`. There OCIO is built with different flags than what is used in nixpkgs. It might also just need some love to add the right linker flags.
```
% nix-build -A pkgs.djv
...

[ 47%] Building CXX object lib/djvUI/CMakeFiles/djvUI.dir/LineEditBase.cpp.o
/nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld: /nix/store/8n4pihciwnzypxs31igjqd87cn0kf3k8-opencolorio-1.1.1/lib/static/libOpenColorIO.a(OCIOYaml.cpp.o): in function `OpenColorIO::v1::(anonymous namespace)::load(YAML::Node const&, OpenColorIO::v1::TransformDirection&)':
(.text+0x1f5): undefined reference to `YAML::Node::GetScalar(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&) const'
/nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld: /nix/store/8n4pihciwnzypxs31igjqd87cn0kf3k8-opencolorio-1.1.1/lib/static/libOpenColorIO.a(OCIOYaml.cpp.o): in function `OpenColorIO::v1::(anonymous namespace)::EmitBaseTransformKeyValues(YAML::Emitter&, std::tr1::shared_ptr<OpenColorIO::v1::Transform const> const&)':
(.text+0x2b1): undefined reference to `YAML::Emitter::SetLocalValue(YAML::EMITTER_MANIP)'
/nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld: (.text+0x2cd): undefined reference to `YAML::Emitter::SetLocalValue(YAML::EMITTER_MANIP)'
/nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld: (.text+0x2da): undefined reference to `YAML::Emitter::SetLocalValue(YAML::EMITTER_MANIP)'
/nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld: /nix/store/8n4pihciwnzypxs31igjqd87cn0kf3k8-opencolorio-1.1.1/lib/static/libOpenColorIO.a(OCIOYaml.cpp.o): in function `OpenColorIO::v1::(anonymous namespace)::save(YAML::Emitter&, std::tr1::shared_ptr<OpenColorIO::v1::TruelightTransform const>)':
(.text+0x7c6): undefined reference to `YAML::Emitter::Write(YAML::_Tag const&)'
/nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld: (.text+0x7f3): undefined reference to `YAML::Emitter::SetLocalValue(YAML::EMITTER_MANIP)'
/nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld: (.text+0x800): undefined reference to `YAML::Emitter::SetLocalValue(YAML::EMITTER_MANIP)'

```
