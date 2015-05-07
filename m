From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kopete fails to build on staging
Date: Thu, 07 May 2015 21:15:00 +0000
Message-ID: <7754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7754
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/tmp/nix-build-kopete-4.14.3.drv-0/kopete-4.14.3/protocols/jabber/libjingle/talk/session/phone/linphonemediaengine.cc: In member function 'virtual bo
ol cricket::LinphoneVoiceChannel::SetSendCodecs(const std::vector<cricket::AudioCodec>&)':
/tmp/nix-build-kopete-4.14.3.drv-0/kopete-4.14.3/protocols/jabber/libjingle/talk/session/phone/linphonemediaengine.cc:206:60: error: 'MediaStream' ha
s no member named 'session'
       port2 = rtp_session_get_local_port(audio_stream_->ms.session);
                                                            ^
/tmp/nix-build-kopete-4.14.3.drv-0/kopete-4.14.3/protocols/jabber/libjingle/talk/session/phone/linphonemediaengine.cc:221:58: error: 'MediaStream' ha
s no member named 'session'
     port2 = rtp_session_get_local_port(audio_stream_->ms.session);
                                                          ^
protocols/jabber/libjingle/CMakeFiles/call.dir/build.make:514: recipe for target 'protocols/jabber/libjingle/CMakeFiles/call.dir/talk/session/phone/l
inphonemediaengine.o' failed
make[2]: *** [protocols/jabber/libjingle/CMakeFiles/call.dir/talk/session/phone/linphonemediaengine.o] Error 1
CMakeFiles/Makefile2:4034: recipe for target 'protocols/jabber/libjingle/CMakeFiles/call.dir/all' failed
make[1]: *** [protocols/jabber/libjingle/CMakeFiles/call.dir/all] Error 2
Makefile:126: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/plrqh0k67qcvijkmv63jz9m053z2wiya-kopete-4.14.3.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/2pnkckrq131pbgc0zbk2m9cr1hgzgri2-kdenetwork-4.14.3.drv’: 1 dependencies couldn't be built
```
cc @ttuegel @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7754
