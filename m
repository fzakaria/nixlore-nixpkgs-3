From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb fails to build on darwin
Date: Mon, 08 Aug 2016 02:47:24 +0000
Message-ID: <16450.c238130574@nixpkgs.nixlore.dev>
In-Reply-To: <16450@nixpkgs.nixlore.dev>
References: <16450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16450#issuecomment-238130574
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this, too. This is the failed test from scons:
```
scons: Configure: Checking for C library yaml-cpp... 
build/scons/sconf_temp/conftest_42.c <-
  |
  |
  |
  |int
  |main() {
  |  
  |return 0;
  |}
  |
clang -o build/scons/sconf_temp/conftest_42.o -c -std=c99 -I/nix/store/gis3hdkp03d5wv0vx526hy61hlrwfjmb-cyrus-sasl-2.1.26-dev/include -I/nix/store/wkqxmjz0l87ps7grd68da9lfp8ynlcnh-boost-1.60.0-dev/include -I/nix/store/625qbjbdsh37h9ra2sxpcz37gwv1pphl-gperftools-2.4/include -I/nix/store/wa4lk9z5kqfp6pk5xpjhf3hhixvwkwhp-pcre-cpp-8.38-dev/include -I/nix/store/v0x68ij0agidmv9h2bl88wggc10fcjmb-snappy-1.1.3/include -I/nix/store/j5hz8jr2dh0pi67h43287qpn8ws1mbrr-zlib-1.2.8-dev/include -I/nix/store/jc1iip669i65hdxl99lyvr31mzpfypx8-libyaml-cpp-0.5.3/include -I/nix/store/gis3hdkp03d5wv0vx526hy61hlrwfjmb-cyrus-sasl-2.1.26-dev/include -I/nix/store/wzyr8s3s1f9hv0gfwkn17i9031saslib-openssl-1.0.2h-dev/include -I/nix/store/58c8zd80byw9s1mdkdj4n0wgy166pd14-libpcap-1.7.4/include -fno-omit-frame-pointer -fPIC -fno-strict-aliasing -ggdb -pthread -Wall -Wsign-compare -Wno-unknown-pragmas -Winvalid-pch -O2 -Wno-unused-local-typedefs -Wno-unused-function -Wno-unused-private-field -Wno-deprecated-declarations -Wno-tautological-constant-out-of-range-compare -Wno-unused-const-variable -Wno-missing-braces -Wno-inconsistent-missing-override -Wno-potentially-evaluated-expression -fno-builtin-memcmp -DNDEBUG build/scons/sconf_temp/conftest_42.c
clang -o build/scons/sconf_temp/conftest_42 -L/nix/store/gis3hdkp03d5wv0vx526hy61hlrwfjmb-cyrus-sasl-2.1.26-dev/lib -L/nix/store/wkqxmjz0l87ps7grd68da9lfp8ynlcnh-boost-1.60.0-dev/lib -L/nix/store/625qbjbdsh37h9ra2sxpcz37gwv1pphl-gperftools-2.4/lib -L/nix/store/wa4lk9z5kqfp6pk5xpjhf3hhixvwkwhp-pcre-cpp-8.38-dev/lib -L/nix/store/v0x68ij0agidmv9h2bl88wggc10fcjmb-snappy-1.1.3/lib -L/nix/store/j5hz8jr2dh0pi67h43287qpn8ws1mbrr-zlib-1.2.8-dev/lib -L/nix/store/jc1iip669i65hdxl99lyvr31mzpfypx8-libyaml-cpp-0.5.3/lib -L/nix/store/gis3hdkp03d5wv0vx526hy61hlrwfjmb-cyrus-sasl-2.1.26-dev/lib -L/nix/store/wzyr8s3s1f9hv0gfwkn17i9031saslib-openssl-1.0.2h-dev/lib -L/nix/store/58c8zd80byw9s1mdkdj4n0wgy166pd14-libpcap-1.7.4/lib -fPIC -pthread -Wl,-bind_at_load build/scons/sconf_temp/conftest_42.o -Wl,-all_load -Wl,-noall_load -lssl -lcrypto -lyaml-cpp
clang-3.7: warning: argument unused during compilation: '-pthread'
ld: warning: directory not found for option '-L/nix/store/wkqxmjz0l87ps7grd68da9lfp8ynlcnh-boost-1.60.0-dev/lib'
ld: warning: option -noall_load is obsolete and being ignored
Undefined symbols for architecture x86_64:
  "std::runtime_error::what() const", referenced from:
      vtable for YAML::InvalidNode in libyaml-cpp.a(convert.cpp.o)
      vtable for YAML::RepresentationException in libyaml-cpp.a(convert.cpp.o)
      vtable for YAML::Exception in libyaml-cpp.a(convert.cpp.o)
      vtable for YAML::ParserException in libyaml-cpp.a(exp.cpp.o)
      vtable for YAML::Exception in libyaml-cpp.a(exp.cpp.o)
      vtable for YAML::BadPushback in libyaml-cpp.a(node_data.cpp.o)
      vtable for YAML::RepresentationException in libyaml-cpp.a(node_data.cpp.o)
      ...
  "std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >::compare(char const*) const", referenced from:
      YAML::Directives::TranslateTagHandle(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > const&) const in libyaml-cpp.a(directives.cpp.o)
      YAML::EmitFromEvents::EmitProps(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > const&, unsigned long) in libyaml-cpp.a(emitfromevents.cpp.o)
      YAML::Utils::ComputeStringFormat(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > const&, YAML::EMITTER_MANIP, YAML::FlowType::value, bool) in libyaml-cpp.a(emitterutils.cpp.o)
      YAML::Parser::ParseDirectives() in libyaml-cpp.a(parser.cpp.o)
      YAML::Parser::HandleDirective(YAML::Token const&) in libyaml-cpp.a(parser.cpp.o)
      YAML::SingleDocParser::HandleNode(YAML::EventHandler&) in libyaml-cpp.a(singledocparser.cpp.o)
  "std::__1::__vector_base_common<true>::__throw_length_error() const", referenced from:
      YAML::DecodeBase64(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > const&) in libyaml-cpp.a(binary.cpp.o)
      std::__1::vector<unsigned char, std::__1::allocator<unsigned char> >::__append(unsigned long) in libyaml-cpp.a(binary.cpp.o)
      std::__1::enable_if<(__is_forward_iterator<YAML::SettingChangeBase**>::value) && (is_constructible<YAML::SettingChangeBase*, std::__1::iterator_traits<YAML::SettingChangeBase**>::reference>::value), void>::type std::__1::vector<YAML::SettingChangeBase*, std::__1::allocator<YAML::SettingChangeBase*> >::assign<YAML::SettingChangeBase**>(YAML::SettingChangeBase**, YAML::SettingChangeBase**) in libyaml-cpp.a(emitterstate.cpp.o)
      void std::__1::vector<YAML::EmitterState::Group*, std::__1::allocator<YAML::EmitterState::Group*> >::__push_back_slow_path<YAML::EmitterState::Group* const>(YAML::EmitterState::Group* const&) in libyaml-cpp.a(emitterstate.cpp.o)
      void std::__1::vector<YAML::SettingChangeBase*, std::__1::allocator<YAML::SettingChangeBase*> >::__push_back_slow_path<YAML::SettingChangeBase* const>(YAML::SettingChangeBase* const&) in libyaml-cpp.a(emitterstate.cpp.o)
      std::__1::vector<YAML::RegEx, std::__1::allocator<YAML::RegEx> >::vector(std::__1::vector<YAML::RegEx, std::__1::allocator<YAML::RegEx> > const&) in libyaml-cpp.a(emitterutils.cpp.o)
```
Which looks like a common pattern for trying to compile c++ using a c compiler. Indeed, the test is calling `clang` rather than `clang++`, but I'm not sure why it thinks that's the right thing to do.
