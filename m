From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hexen fails to build; recipe for target 'm_misc.o' failed
Date: Mon, 24 Aug 2015 12:26:15 +0000
Message-ID: <9421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9421
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **Package:** hexen
- **Error:** Makefile:157: recipe for target 'm_misc.o' failed
- **Platform:** openSUSE 13.1, x86_64, XFCE
- **Version:** nix-env (Nix) 1.9

```
sven@linux-etoq:~> nix-env -i hexen      
installing ‘hexen-0.2.3’
these derivations will be built:
  /nix/store/wzwyzvrdqclp7477sczaz82dbq0smcw8-hexen-0.2.3.drv
building path(s) ‘/nix/store/daix9byd3b2586ix62nipd7xhi659wni-hexen-0.2.3’
unpacking sources
unpacking source archive /nix/store/9b424g5f6vg0wiizmi4mid30686pc1g5-hexen-0.2.3.tar.gz
source root is hexen-0.2.3
patching sources
configuring
configure flags: --prefix=/nix/store/daix9byd3b2586ix62nipd7xhi659wni-hexen-0.2.3  
creating cache ./config.cache
checking for a BSD compatible install... /nix/store/a457ywa1haa0sgr9g7a1pgldrg3s798d-coreutils-8.24/bin/install -c
checking whether build environment is sane... yes
checking whether make sets ${MAKE}... yes
checking for working aclocal... missing
checking for working autoconf... missing
checking for working automake... missing
checking for working autoheader... missing
checking for working makeinfo... missing
checking whether make sets ${MAKE}... (cached) yes
checking for gcc... gcc
checking whether the C compiler (gcc  ) works... yes
checking whether the C compiler (gcc  ) is a cross-compiler... no
checking whether we are using GNU C... yes
checking whether gcc accepts -g... yes
checking for a BSD compatible install... /nix/store/a457ywa1haa0sgr9g7a1pgldrg3s798d-coreutils-8.24/bin/install -c
checking for sdl-config... /nix/store/0jm8hvv3icqvdc1f6jlwjcy5m7y7442c-SDL-1.2.15/bin/sdl-config
checking for SDL - version >= 1.0.1... yes
updating cache ./config.cache
creating ./config.status
creating Makefile
building
make flags: SHELL=/nix/store/zmd4jk4db5lgxb8l93mhkvr3x92g2sx2-bash-4.3-p39/bin/bash    
gcc -DPACKAGE=\"hexen\" -DVERSION=\"0.2.3\"  -I. -I.      -g -O2 -I/nix/store/0jm8hvv3icqvdc1f6jlwjcy5m7y7442c-SDL-1.2.15/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT -DSDL -DVER_ID="BCP" -DDEMO_WAD -c a_action.c
a_action.c: In function 'A_Summon':
a_action.c:622:12: warning: cast to pointer from integer of different size [-Wint-to-pointer-cast]
   master = (mobj_t *)actor->special1;
            ^
a_action.c: In function 'A_ThrustInitDn':
a_action.c:1081:20: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
  actor->special1 = (int)mo;
                    ^
a_action.c: In function 'A_ThrustRaise':
a_action.c:1099:17: warning: cast to pointer from integer of different size [-Wint-to-pointer-cast]
   P_RemoveMobj( (mobj_t *)actor->special1 );
                 ^
gcc -DPACKAGE=\"hexen\" -DVERSION=\"0.2.3\"  -I. -I.      -g -O2 -I/nix/store/0jm8hvv3icqvdc1f6jlwjcy5m7y7442c-SDL-1.2.15/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT -DSDL -DVER_ID="BCP" -DDEMO_WAD -c am_map.c
gcc -DPACKAGE=\"hexen\" -DVERSION=\"0.2.3\"  -I. -I.      -g -O2 -I/nix/store/0jm8hvv3icqvdc1f6jlwjcy5m7y7442c-SDL-1.2.15/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT -DSDL -DVER_ID="BCP" -DDEMO_WAD -c ct_chat.c
gcc -DPACKAGE=\"hexen\" -DVERSION=\"0.2.3\"  -I. -I.      -g -O2 -I/nix/store/0jm8hvv3icqvdc1f6jlwjcy5m7y7442c-SDL-1.2.15/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT -DSDL -DVER_ID="BCP" -DDEMO_WAD -c d_net.c
d_net.c: In function 'NetbufferSize':
d_net.c:75:9: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
  return (int)&(((doomdata_t *)0)->cmds[netbuffer->numtics]);
         ^
d_net.c: In function 'NetbufferChecksum':
d_net.c:89:26: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
  l = (NetbufferSize () - (int)&(((doomdata_t *)0)->retransmitfrom))/4;
                          ^
gcc -DPACKAGE=\"hexen\" -DVERSION=\"0.2.3\"  -I. -I.      -g -O2 -I/nix/store/0jm8hvv3icqvdc1f6jlwjcy5m7y7442c-SDL-1.2.15/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT -DSDL -DVER_ID="BCP" -DDEMO_WAD -c f_finale.c
gcc -DPACKAGE=\"hexen\" -DVERSION=\"0.2.3\"  -I. -I.      -g -O2 -I/nix/store/0jm8hvv3icqvdc1f6jlwjcy5m7y7442c-SDL-1.2.15/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT -DSDL -DVER_ID="BCP" -DDEMO_WAD -c g_game.c
gcc -DPACKAGE=\"hexen\" -DVERSION=\"0.2.3\"  -I. -I.      -g -O2 -I/nix/store/0jm8hvv3icqvdc1f6jlwjcy5m7y7442c-SDL-1.2.15/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT -DSDL -DVER_ID="BCP" -DDEMO_WAD -c h2_main.c
gcc -DPACKAGE=\"hexen\" -DVERSION=\"0.2.3\"  -I. -I.      -g -O2 -I/nix/store/0jm8hvv3icqvdc1f6jlwjcy5m7y7442c-SDL-1.2.15/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT -DSDL -DVER_ID="BCP" -DDEMO_WAD -c i_cdmus_sdl.c
gcc -DPACKAGE=\"hexen\" -DVERSION=\"0.2.3\"  -I. -I.      -g -O2 -I/nix/store/0jm8hvv3icqvdc1f6jlwjcy5m7y7442c-SDL-1.2.15/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT -DSDL -DVER_ID="BCP" -DDEMO_WAD -c i_cyber.c
gcc -DPACKAGE=\"hexen\" -DVERSION=\"0.2.3\"  -I. -I.      -g -O2 -I/nix/store/0jm8hvv3icqvdc1f6jlwjcy5m7y7442c-SDL-1.2.15/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT -DSDL -DVER_ID="BCP" -DDEMO_WAD -c i_sdl.c
i_sdl.c: In function 'I_ZoneBase':
i_sdl.c:1994:34: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
  ST_Message ("ZoneBase: 0x%X\n", (int)ptr);
                                  ^
i_sdl.c: In function 'I_InitNetwork':
i_sdl.c:2098:12: warning: cast to pointer from integer of different size [-Wint-to-pointer-cast]
  doomcom = (doomcom_t *)atoi(myargv[i+1]);
            ^
i_sdl.c: In function 'I_CheckExternDriver':
i_sdl.c:2130:17: warning: cast to pointer from integer of different size [-Wint-to-pointer-cast]
  i_ExternData = (externdata_t *)atoi(myargv[i+1]);
                 ^
gcc -DPACKAGE=\"hexen\" -DVERSION=\"0.2.3\"  -I. -I.      -g -O2 -I/nix/store/0jm8hvv3icqvdc1f6jlwjcy5m7y7442c-SDL-1.2.15/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT -DSDL -DVER_ID="BCP" -DDEMO_WAD -c i_sound.c
gcc -DPACKAGE=\"hexen\" -DVERSION=\"0.2.3\"  -I. -I.      -g -O2 -I/nix/store/0jm8hvv3icqvdc1f6jlwjcy5m7y7442c-SDL-1.2.15/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT -DSDL -DVER_ID="BCP" -DDEMO_WAD -c in_lude.c
gcc -DPACKAGE=\"hexen\" -DVERSION=\"0.2.3\"  -I. -I.      -g -O2 -I/nix/store/0jm8hvv3icqvdc1f6jlwjcy5m7y7442c-SDL-1.2.15/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT -DSDL -DVER_ID="BCP" -DDEMO_WAD -c info.c
gcc -DPACKAGE=\"hexen\" -DVERSION=\"0.2.3\"  -I. -I.      -g -O2 -I/nix/store/0jm8hvv3icqvdc1f6jlwjcy5m7y7442c-SDL-1.2.15/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT -DSDL -DVER_ID="BCP" -DDEMO_WAD -c m_misc.c
m_misc.c:602:34: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
  { "savedir", (int *) &SavePath, (int) DEFAULT_SAVEPATH },
                                  ^
m_misc.c:602:2: error: initializer element is not constant
  { "savedir", (int *) &SavePath, (int) DEFAULT_SAVEPATH },
  ^
m_misc.c:602:2: error: (near initialization for 'defaults[43].defaultvalue')
m_misc.c:606:43: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
  { "chatmacro0", (int *) &chat_macros[0], (int) HUSTR_CHATMACRO0 },
                                           ^
m_misc.c:606:2: error: initializer element is not constant
  { "chatmacro0", (int *) &chat_macros[0], (int) HUSTR_CHATMACRO0 },
  ^
m_misc.c:606:2: error: (near initialization for 'defaults[45].defaultvalue')
m_misc.c:607:43: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
  { "chatmacro1", (int *) &chat_macros[1], (int) HUSTR_CHATMACRO1 },
                                           ^
m_misc.c:607:2: error: initializer element is not constant
  { "chatmacro1", (int *) &chat_macros[1], (int) HUSTR_CHATMACRO1 },
  ^
m_misc.c:607:2: error: (near initialization for 'defaults[46].defaultvalue')
m_misc.c:608:43: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
  { "chatmacro2", (int *) &chat_macros[2], (int) HUSTR_CHATMACRO2 },
                                           ^
m_misc.c:608:2: error: initializer element is not constant
  { "chatmacro2", (int *) &chat_macros[2], (int) HUSTR_CHATMACRO2 },
  ^
m_misc.c:608:2: error: (near initialization for 'defaults[47].defaultvalue')
m_misc.c:609:43: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
  { "chatmacro3", (int *) &chat_macros[3], (int) HUSTR_CHATMACRO3 },
                                           ^
m_misc.c:609:2: error: initializer element is not constant
  { "chatmacro3", (int *) &chat_macros[3], (int) HUSTR_CHATMACRO3 },
  ^
m_misc.c:609:2: error: (near initialization for 'defaults[48].defaultvalue')
m_misc.c:610:43: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
  { "chatmacro4", (int *) &chat_macros[4], (int) HUSTR_CHATMACRO4 },
                                           ^
m_misc.c:610:2: error: initializer element is not constant
  { "chatmacro4", (int *) &chat_macros[4], (int) HUSTR_CHATMACRO4 },
  ^
m_misc.c:610:2: error: (near initialization for 'defaults[49].defaultvalue')
m_misc.c:611:43: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
  { "chatmacro5", (int *) &chat_macros[5], (int) HUSTR_CHATMACRO5 },
                                           ^
m_misc.c:611:2: error: initializer element is not constant
  { "chatmacro5", (int *) &chat_macros[5], (int) HUSTR_CHATMACRO5 },
  ^
m_misc.c:611:2: error: (near initialization for 'defaults[50].defaultvalue')
m_misc.c:612:43: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
  { "chatmacro6", (int *) &chat_macros[6], (int) HUSTR_CHATMACRO6 },
                                           ^
m_misc.c:612:2: error: initializer element is not constant
  { "chatmacro6", (int *) &chat_macros[6], (int) HUSTR_CHATMACRO6 },
  ^
m_misc.c:612:2: error: (near initialization for 'defaults[51].defaultvalue')
m_misc.c:613:43: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
  { "chatmacro7", (int *) &chat_macros[7], (int) HUSTR_CHATMACRO7 },
                                           ^
m_misc.c:613:2: error: initializer element is not constant
  { "chatmacro7", (int *) &chat_macros[7], (int) HUSTR_CHATMACRO7 },
  ^
m_misc.c:613:2: error: (near initialization for 'defaults[52].defaultvalue')
m_misc.c:614:43: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
  { "chatmacro8", (int *) &chat_macros[8], (int) HUSTR_CHATMACRO8 },
                                           ^
m_misc.c:614:2: error: initializer element is not constant
  { "chatmacro8", (int *) &chat_macros[8], (int) HUSTR_CHATMACRO8 },
  ^
m_misc.c:614:2: error: (near initialization for 'defaults[53].defaultvalue')
m_misc.c:615:43: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
  { "chatmacro9", (int *) &chat_macros[9], (int) HUSTR_CHATMACRO9 }
                                           ^
m_misc.c:615:2: error: initializer element is not constant
  { "chatmacro9", (int *) &chat_macros[9], (int) HUSTR_CHATMACRO9 }
  ^
m_misc.c:615:2: error: (near initialization for 'defaults[54].defaultvalue')
m_misc.c: In function 'M_LoadDefaults':
m_misc.c:737:32: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
        *defaults[i].location = (int)newstring;
                                ^
Makefile:157: recipe for target 'm_misc.o' failed
make: *** [m_misc.o] Error 1
builder for ‘/nix/store/wzwyzvrdqclp7477sczaz82dbq0smcw8-hexen-0.2.3.drv’ failed with exit code 2
error: build of ‘/nix/store/wzwyzvrdqclp7477sczaz82dbq0smcw8-hexen-0.2.3.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9421
