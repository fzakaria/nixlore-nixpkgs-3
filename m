From: "andrew-field" <andrew-field@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill-log: init at 10.1.0
Date: Fri, 18 Dec 2026 15:33:40 +0000
Message-ID: <602827.c7845096157@nixpkgs.nixlore.dev>
In-Reply-To: <602827@nixpkgs.nixlore.dev>
References: <602827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602827#issuecomment-7845096157
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218153340.pDzEixooJCPr2p_xdjyWsDwexZ-ya5WDm6V41YgWWa4@z>

> Hi, Quill maintainer here. I opened [iw4x/launcher#84](https://github.com/iw4x/launcher/pull/84) to update the launcher to Quill 14.1.0, the latest release.
>
> Nixpkgs currently has 14.0.0. I checked that the updated logging code compiles against that version too, though the launcher manifest pins 14.1.0. I'm not sure what else is needed on the build2 packaging side, but hopefully this helps avoid maintaining a separate Quill 10 package once the update lands.

That's great, thanks! I hope that gets merged.

Before it is merged I'm trying to patch it on the nix side with:
```

substituteInPlace launcher/launcher-log.cxx \
      --replace-fail "quill::ClockSourceType::System" "quill::ClockSource::system ()"
      
substituteInPlace launcher/launcher-log.hxx \
      --replace-fail "\"\", L, f, l" "L, {f, l}"
```
 When inspecting the patched files, it seems to be correctly patched, but I get the error:
```
error: process g++ exited with code 1
  info: command line: g++ -I/build/source/launcher/launcher/pregenerated -I/build/source/launcher -I/build/source/launcher -DNDEBUG -DLIBBOOST_PROCESS_SHARED -DLIBBLAKE3_SHARED -isystem /nix/store/301y61bmvjdknk2qsfhgnj87wq3giq7k-miniz-3.1.2/include/miniz -DLIBBOOST_JSON_SHARED -DLIBBOOST_FILESYSTEM_SHARED -DLIBSSL_SHARED -DLIBCRYPTO_SHARED -DLIBFTXUI_COMPONENT_STATIC -DLIBFTXUI_DOM_STATIC -DLIBFTXUI_SCREEN_STATIC -DLIBODB_SHARED -DLIBODB_SQLITE_SHARED -O2 -Wno-unknown-pragmas -Wno-mismatched-new-delete -std=c++26 -fdiagnostics-color -finput-charset=UTF-8 -o launcher/steam/steam-proton.a.o -c -x c++ /build/source/launcher/launcher/steam/steam-proton.cxx
  info: while updating launcher/steam/obja{steam-proton}
  info: while updating launcher/liba{launcher}
  info: while updating launcher/exe{iw4x-launcher}
  info: while updating dir{launcher/}
  info: while updating dir{./}
In file included from /build/source/launcher/launcher/launcher-steam-proton.cxx:19:
/build/source/launcher/launcher/launcher-log.hxx: In instantiation of 'launcher::log::error<C, A>::error(C, const char*, A&& ..., quill::v14::SourceLocation) [with C = launcher::categories::steam; A = {const char*}]':
/build/source/launcher/launcher/launcher-steam-proton.cxx:147:100:   required from here
  147 |       launcher::log::error (categories::steam{}, "failed to create steam_appid.txt: {}", ex.what ());
      |                                                                                                    ^
/build/source/launcher/launcher/launcher-log.hxx:55:307: error: class template argument deduction failed:
   55 |     #define LAUNCHER_LOG_SEVERITY(N, L)                                            \
      |                                                                                                                                                                                                                                                                                                                   ^                                          
/build/source/launcher/launcher/launcher-log.hxx:86:5: note: in expansion of macro 'LAUNCHER_LOG_SEVERITY'
   86 |     LAUNCHER_LOG_SEVERITY (error,    quill::LogLevel::Error);
      |     ^~~~~~~~~~~~~~~~~~~~~
/build/source/launcher/launcher/launcher-log.hxx:55:307: error: call of overloaded 'log(quill::v14::Logger*&, quill::v14::LogLevel, <brace-enclosed initializer list>, const char*)' is ambiguous
/build/source/launcher/launcher/launcher-log.hxx:86:5: note: in expansion of macro 'LAUNCHER_LOG_SEVERITY'
   86 |     LAUNCHER_LOG_SEVERITY (error,    quill::LogLevel::Error);
      |     ^~~~~~~~~~~~~~~~~~~~~
  • there are 4 candidates
  • in expansion of macro 'LAUNCHER_LOG_SEVERITY'
       86 |     LAUNCHER_LOG_SEVERITY (error,    quill::LogLevel::Error);
          |     ^~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/launcher/launcher/launcher-log.hxx:8:
    • candidate 1: 'log(TLogger*, quill::v14::LogLevel, const quill::v14::Tags&, const char*, Args&& ..., quill::v14::SourceLocation) -> quill::v14::log<TLogger, Args> [with TLogger = quill::v14::LoggerImpl<quill::v14::FrontendOptions>; Args = {}]'
      /nix/store/l5ml4r8hpvnsajpjcla6hdqrprmdj5l3-quill-log-14.0.0/include/quill/LogFunctions.h:517:3:
        517 |   log(TLogger* logger, LogLevel log_level, Tags const& tags, char const* fmt, Args&&... args,
            |   ^~~
    • candidate 2: 'log(TLogger*, quill::v14::LogLevel, const quill::v14::detail::literal_formats::FormatString&, Args&& ...) -> quill::v14::log<TLogger, Args> [with TLogger = quill::v14::LoggerImpl<quill::v14::FrontendOptions>; Args = {const char*}]'
      /nix/store/l5ml4r8hpvnsajpjcla6hdqrprmdj5l3-quill-log-14.0.0/include/quill/LogFunctions.h:505:3:
        505 |   log(TLogger* logger, LogLevel log_level, detail::FormatString const& fmt, Args&&... args)
            |   ^~~
    • candidate 3: 'quill::v14::log(TLogger*, LogLevel, const Tags&, const char*, Args&& ...) -> log<TLogger, Args ...> [with TLogger = LoggerImpl<FrontendOptions>; Args = {}]'
      /nix/store/l5ml4r8hpvnsajpjcla6hdqrprmdj5l3-quill-log-14.0.0/include/quill/LogFunctions.h:529:1:
        529 | log(TLogger*, LogLevel, Tags const& tags, char const*, Args&&...) -> log<TLogger, Args...>;
            | ^~~
    • candidate 4: 'quill::v14::log(TLogger*, LogLevel, const detail::literal_formats::FormatString&, Args&& ...) -> log<TLogger, Args ...> [with TLogger = LoggerImpl<FrontendOptions>; Args = {const char*}]'
      /nix/store/l5ml4r8hpvnsajpjcla6hdqrprmdj5l3-quill-log-14.0.0/include/quill/LogFunctions.h:526:1:
        526 | log(TLogger*, LogLevel, detail::FormatString const&, Args&&...) -> log<TLogger, Args...>;
            | ^~~
/build/source/launcher/launcher/launcher-log.hxx: In instantiation of 'launcher::log::warning<C, A>::warning(C, const char*, A&& ..., quill::v14::SourceLocation) [with C = launcher::categories::steam; A = {const char*}]':
/build/source/launcher/launcher/launcher-steam-proton.cxx:167:41:   required from here
  167 |                               ex.what ());
      |                                         ^
/build/source/launcher/launcher/launcher-log.hxx:55:307: error: class template argument deduction failed:
   55 |     #define LAUNCHER_LOG_SEVERITY(N, L)                                            \
      |                                                                                                                                                                                                                                                                                                                   ^                                          
/build/source/launcher/launcher/launcher-log.hxx:85:5: note: in expansion of macro 'LAUNCHER_LOG_SEVERITY'
   85 |     LAUNCHER_LOG_SEVERITY (warning,  quill::LogLevel::Warning);
      |     ^~~~~~~~~~~~~~~~~~~~~
/build/source/launcher/launcher/launcher-log.hxx:55:307: error: call of overloaded 'log(quill::v14::Logger*&, quill::v14::LogLevel, <brace-enclosed initializer list>, const char*)' is ambiguous
/build/source/launcher/launcher/launcher-log.hxx:85:5: note: in expansion of macro 'LAUNCHER_LOG_SEVERITY'
   85 |     LAUNCHER_LOG_SEVERITY (warning,  quill::LogLevel::Warning);
      |     ^~~~~~~~~~~~~~~~~~~~~
  • there are 4 candidates
  • in expansion of macro 'LAUNCHER_LOG_SEVERITY'
       85 |     LAUNCHER_LOG_SEVERITY (warning,  quill::LogLevel::Warning);
          |     ^~~~~~~~~~~~~~~~~~~~~
    • candidate 1: 'log(TLogger*, quill::v14::LogLevel, const quill::v14::Tags&, const char*, Args&& ..., quill::v14::SourceLocation) -> quill::v14::log<TLogger, Args> [with TLogger = quill::v14::LoggerImpl<quill::v14::FrontendOptions>; Args = {}]'
      /nix/store/l5ml4r8hpvnsajpjcla6hdqrprmdj5l3-quill-log-14.0.0/include/quill/LogFunctions.h:517:3:
        517 |   log(TLogger* logger, LogLevel log_level, Tags const& tags, char const* fmt, Args&&... args,
            |   ^~~
    • candidate 2: 'log(TLogger*, quill::v14::LogLevel, const quill::v14::detail::literal_formats::FormatString&, Args&& ...) -> quill::v14::log<TLogger, Args> [with TLogger = quill::v14::LoggerImpl<quill::v14::FrontendOptions>; Args = {const char*}]'
      /nix/store/l5ml4r8hpvnsajpjcla6hdqrprmdj5l3-quill-log-14.0.0/include/quill/LogFunctions.h:505:3:
        505 |   log(TLogger* logger, LogLevel log_level, detail::FormatString const& fmt, Args&&... args)
            |   ^~~
    • candidate 3: 'quill::v14::log(TLogger*, LogLevel, const Tags&, const char*, Args&& ...) -> log<TLogger, Args ...> [with TLogger = LoggerImpl<FrontendOptions>; Args = {}]'
      /nix/store/l5ml4r8hpvnsajpjcla6hdqrprmdj5l3-quill-log-14.0.0/include/quill/LogFunctions.h:529:1:
        529 | log(TLogger*, LogLevel, Tags const& tags, char const*, Args&&...) -> log<TLogger, Args...>;
            | ^~~
    • candidate 4: 'quill::v14::log(TLogger*, LogLevel, const detail::literal_formats::FormatString&, Args&& ...) -> log<TLogger, Args ...> [with TLogger = LoggerImpl<FrontendOptions>; Args = {const char*}]'
      /nix/store/l5ml4r8hpvnsajpjcla6hdqrprmdj5l3-quill-log-14.0.0/include/quill/LogFunctions.h:526:1:
        526 | log(TLogger*, LogLevel, detail::FormatString const&, Args&&...) -> log<TLogger, Args...>;
            | ^~~
```
which I don't understand if your upstream patch worked, and my build worked before this change using the quill-log version 10. Fixing/finding the right candidate seems out of my depth...

This result is the same for v1.1.8 and the latest from master.
