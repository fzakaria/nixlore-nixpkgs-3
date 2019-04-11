From: "eri451" <eri451@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] torcs: anonscm.debian.org has moved
Date: Thu, 11 Apr 2019 22:03:27 +0000
Message-ID: <59316.c482338078@nixpkgs.nixlore.dev>
In-Reply-To: <59316@nixpkgs.nixlore.dev>
References: <59316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59316#issuecomment-482338078
X-GitHub-Login: eri451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to build it on my system, but it failed because of a invalid conversion in OpenALMusicPlayer.cpp

> make[4]: Entering directory '/build/torcs-1.3.7/src/libs/musicplayer'                                                               
> gcc -E  -M -D__DEPEND__ -I/build/torcs-1.3.7/export/include -I/build/torcs-1.3.7 -D_DEFAULT_SOURCE -DSHM -DHAVE_CONFIG_H   SoundStream.cpp OggSoundStream.cpp OpenALMusicPlayer.cpp musicplayer.cpp > .depend                                                          
> g++ -I/build/torcs-1.3.7/export/include -I/build/torcs-1.3.7 -g -O2 -Wall -fPIC -fno-strict-aliasing -O2 -DUSE_RANDR_EXT -DGL_GLEXT_PROTOTYPES -Wall -fPIC -fno-strict-aliasing -O2 -DUSE_RANDR_EXT -DGL_GLEXT_PROTOTYPES  -D_DEFAULT_SOURCE -DSHM -DHAVE_CONFIG_H  -c SoundStream.cpp
> g++ -I/build/torcs-1.3.7/export/include -I/build/torcs-1.3.7 -g -O2 -Wall -fPIC -fno-strict-aliasing -O2 -DUSE_RANDR_EXT -DGL_GLEXT_PROTOTYPES -Wall -fPIC -fno-strict-aliasing -O2 -DUSE_RANDR_EXT -DGL_GLEXT_PROTOTYPES  -D_DEFAULT_SOURCE -DSHM -DHAVE_CONFIG_H  -c OggSoundStream.cpp
> g++ -I/build/torcs-1.3.7/export/include -I/build/torcs-1.3.7 -g -O2 -Wall -fPIC -fno-strict-aliasing -O2 -DUSE_RANDR_EXT -DGL_GLEXT_PROTOTYPES -Wall -fPIC -fno-strict-aliasing -O2 -DUSE_RANDR_EXT -DGL_GLEXT_PROTOTYPES  -D_DEFAULT_SOURCE -DSHM -DHAVE_CONFIG_H  -c OpenALMusicPlayer.cpp
> OpenALMusicPlayer.cpp: In member function 'virtual bool OpenALMusicPlayer::streamBuffer(ALuint)':
> OpenALMusicPlayer.cpp:164:22: error: invalid conversion from 'char' to 'const char*' [-fpermissive]
>   const char* error = '\0';
> 
> make[4]: *** [/build/torcs-1.3.7/Make-default.mk:240: OpenALMusicPlayer.o] Error 1
> make[4]: Leaving directory '/build/torcs-1.3.7/src/libs/musicplayer'
> make[3]: *** [/build/torcs-1.3.7/Make-default.mk:679: subdirs] Error 1
> make[3]: Leaving directory '/build/torcs-1.3.7/src/libs'
> make[2]: *** [/build/torcs-1.3.7/Make-default.mk:679: subdirs] Error 1
> make[2]: Leaving directory '/build/torcs-1.3.7/src'
> make[1]: *** [/build/torcs-1.3.7/Make-default.mk:679: subdirs] Error 1
> make[1]: Leaving directory '/build/torcs-1.3.7'
> make: *** [Makefile:32: restart] Error 2
> builder for '/nix/store/39nqla9fscgp525w8nqq177jc3rsrybp-torcs-1.3.7.drv' failed with exit code 2
> error: build of '/nix/store/39nqla9fscgp525w8nqq177jc3rsrybp-torcs-1.3.7.drv' failed
