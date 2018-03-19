From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rhvoice: init at 0.5
Date: Mon, 19 Mar 2018 05:50:44 +0000
Message-ID: <32979.c374108070@nixpkgs.nixlore.dev>
In-Reply-To: <32979@nixpkgs.nixlore.dev>
References: <32979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32979#issuecomment-374108070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32979&attempt_id=9e747bc6-3296-4b17-8a24-b32c910d3a78)

Attempted: rhvoice

Partial log (click to expand)
```
src/include/core/xml.hpp: In instantiation of 'void RHVoice::xml::parser<ch>::parse(const input_iterator&, const input_iterator&, RHVoice::document&) [with input_iterator = const wchar_t*; ch = wchar_t]':
src/include/core/document.hpp:575:5:   required from 'static std::auto_ptr<RHVoice::document> RHVoice::document::create_from_ssml(const RHVoice::smart_ptr<RHVoice::engine>&, const input_iterator&, const input_iterator&, const RHVoice::voice_profile&) [with input_iterator = const wchar_t*]'
src/lib/lib.cpp:221:41:   required from 'RHVoice_message_struct::RHVoice_message_struct(const RHVoice::smart_ptr<RHVoice::engine>&, const RHVoice_callbacks&, const ch*, unsigned int, RHVoice_message_type, const RHVoice_synth_params*, void*) [with ch = wchar_t]'
src/lib/lib.cpp:117:13:   required from 'RHVoice_message_struct* RHVoice_tts_engine_struct::new_message(const ch*, unsigned int, RHVoice_message_type, const RHVoice_synth_params*, void*) const [with ch = wchar_t; RHVoice_message = RHVoice_message_struct*]'
src/lib/lib.cpp:332:98:   required from here
src/include/core/xml.hpp:361:20: error: invalid operands of types '<unresolved overloaded function type>' and 'const int' to binary 'operator<'
scons: *** [build/linux/lib/lib.os] Error 1
scons: building terminated because of errors.
builder for '/nix/store/7fwigv7w55708vq8hszz7znfgvjhiidn-rhvoice-0.5.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/7fwigv7w55708vq8hszz7znfgvjhiidn-rhvoice-0.5.drv' failed
```
